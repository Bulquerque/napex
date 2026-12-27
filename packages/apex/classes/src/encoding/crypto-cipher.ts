// Crypto.encrypt, decrypt and their managed IV forms: AES-CBC (cases crypto/010, 011, 013 and 014, strings/092) and AES256-GCM (cases crypto/012 to 015).

import { createCipheriv, createDecipheriv, randomBytes } from 'node:crypto';
import { ApexException, NotImplementedError, blobValue, nullArgument, type NativeContext, type NativeMethod, type Value } from '@napex/apex-model';
import { blobArg } from './blob.ts';

const ENCRYPT_LIMIT = 1_048_576;
const DECRYPT_LIMIT = 1_048_608;
const GCM_IV = 12;
const GCM_TAG = 16;
const CBC_BLOCK = 16;

const invalidParameter = (message: string) => new ApexException('System.InvalidParameterValueException', message);
const securityError = (message: string) => new ApexException('System.SecurityException', message);
const badPadding = () => securityError('Given final block not properly padded. Such issues can arise if a bad key is used during decryption.');
const badIv = (bytes: number) => invalidParameter(`Invalid initialization vector. Must be ${bytes} bytes.`);
const blob = (...parts: Uint8Array[]) => blobValue(new Uint8Array(Buffer.concat(parts)));

function requireAlgorithm(name: string): { bits: number; gcm: boolean } {
  if (name === 'AES256-GCM') return { bits: 256, gcm: true };
  const m = /^AES(128|192|256)(-CBC)?$/.exec(name);
  if (!m) throw invalidParameter(`Invalid algorithm '${name}'. Must be one of: AES128, AES192, AES256, AES128-CBC, AES192-CBC, AES256-CBC, or AES256-GCM.`);
  return { bits: Number(m[1]), gcm: false };
}

function requireKey(key: Value, bits: number): Uint8Array {
  const bytes = blobArg(key);
  if (bytes.length !== bits / 8) throw invalidParameter(`Invalid private key. Must be ${bits / 8} bytes.`);
  return bytes;
}

function requireSize(data: Uint8Array, limit: number): void {
  if (data.length > limit) throw invalidParameter(`Invalid data. Input data is ${data.length} bytes, which exceeds the limit of ${limit} bytes.`);
}

function cipherArgs(algorithm: Value | undefined, key: Value | undefined, iv: Value | undefined, data: Value | undefined) {
  if (algorithm?.t !== 'String' || !key || !data) throw nullArgument();
  const namesGcm = /gcm/i.test(algorithm.v);
  if (!iv && !namesGcm) throw nullArgument();
  if (iv && namesGcm) throw invalidParameter('Not expecting a customer provided IV for encrypt/decrypt with AES/GCM.');
  return { name: algorithm.v, key, iv: iv ? blobArg(iv) : undefined, data: blobArg(data) };
}

function encryptCbc(key: Uint8Array, iv: Uint8Array, data: Uint8Array): Uint8Array[] {
  const cipher = createCipheriv(`aes-${key.length * 8}-cbc`, key, iv);
  return [cipher.update(data), cipher.final()];
}

function decryptCbc(key: Uint8Array, iv: Uint8Array, data: Uint8Array): Value {
  try {
    const decipher = createDecipheriv(`aes-${key.length * 8}-cbc`, key, iv);
    return blob(decipher.update(data), decipher.final());
  } catch {
    throw badPadding();
  }
}

function encryptGcm(key: Uint8Array, data: Uint8Array): Value {
  const iv = randomBytes(GCM_IV);
  const cipher = createCipheriv('aes-256-gcm', key, iv);
  const text = [cipher.update(data), cipher.final()];
  return blob(Uint8Array.of(GCM_IV), iv, ...text, cipher.getAuthTag());
}

function requireGcmHeader(data: Uint8Array): void {
  if (data.length <= GCM_IV || data[0] !== GCM_IV) throw badIv(GCM_IV);
}

function decryptGcm(key: Uint8Array, data: Uint8Array): Value {
  const sealed = data.subarray(1 + GCM_IV);
  if (sealed.length < GCM_TAG) throw securityError('data too short');
  const decipher = createDecipheriv('aes-256-gcm', key, data.subarray(1, 1 + GCM_IV));
  decipher.setAuthTag(sealed.subarray(-GCM_TAG));
  try {
    return blob(decipher.update(sealed.subarray(0, -GCM_TAG)), decipher.final());
  } catch {
    throw securityError('mac check in GCM failed');
  }
}

function managedIvArgs(ctx: NativeContext, [algorithm, key, data]: Value[]): { key: Uint8Array; data: Uint8Array } {
  if (algorithm?.t !== 'String' || !key) throw nullArgument();
  if (algorithm.v === 'AES256-GCM') throw new NotImplementedError('Crypto with a managed IV in AES256-GCM', ctx.loc);
  const bytes = requireKey(key, requireAlgorithm(algorithm.v).bits);
  if (data === null || data === undefined) throw nullArgument();
  return { key: bytes, data: blobArg(data) };
}

const jwe: NativeMethod = {
  params: ['String', 'String', 'Blob', 'Blob', 'Blob', 'Blob', 'Blob', 'Blob', 'Blob'],
  returns: 'Blob',
  impl: (ctx: NativeContext) => {
    throw new NotImplementedError('Crypto.encrypt and decrypt of a JWE token', ctx.loc);
  },
};

export const cipherMethods: Record<string, NativeMethod | NativeMethod[]> = {
  encrypt: [
    {
      params: ['String', 'Blob', 'Blob', 'Blob'],
      returns: 'Blob',
      impl: (_: NativeContext, [algorithm, secretKey, vector, clearData]: Value[]) => {
        const { name, key, iv, data } = cipherArgs(algorithm, secretKey, vector, clearData);
        const { bits, gcm } = requireAlgorithm(name);
        const bytes = requireKey(key, bits);
        if (iv && iv.length !== CBC_BLOCK) throw badIv(CBC_BLOCK);
        requireSize(data, ENCRYPT_LIMIT);
        return gcm ? encryptGcm(bytes, data) : blob(...encryptCbc(bytes, iv!, data));
      },
    },
    jwe,
  ],
  decrypt: [
    {
      params: ['String', 'Blob', 'Blob', 'Blob'],
      returns: 'Blob',
      impl: (ctx: NativeContext, [algorithm, secretKey, vector, encrypted]: Value[]) => {
        const { name, key, iv, data } = cipherArgs(algorithm, secretKey, vector, encrypted);
        if (!iv) requireGcmHeader(data);
        const { bits, gcm } = requireAlgorithm(name);
        const bytes = requireKey(key, bits);
        if (iv && iv.length !== CBC_BLOCK) throw badIv(CBC_BLOCK);
        requireSize(data, DECRYPT_LIMIT);
        if (gcm) return decryptGcm(bytes, data);
        if (data.length === 0) return blob();
        if (data.length % CBC_BLOCK !== 0) throw securityError('Input length must be multiple of 16 when decrypting with padded cipher');
        return decryptCbc(bytes, iv!, data);
      },
    },
    jwe,
  ],
  encryptWithManagedIV: {
    params: ['String', 'Blob', 'Blob'],
    returns: 'Blob',
    impl: (ctx: NativeContext, args: Value[]) => {
      const { key, data } = managedIvArgs(ctx, args);
      const iv = randomBytes(CBC_BLOCK);
      return blob(iv, ...encryptCbc(key, iv, data));
    },
  },
  decryptWithManagedIV: {
    params: ['String', 'Blob', 'Blob'],
    returns: 'Blob',
    impl: (ctx: NativeContext, args: Value[]) => {
      const { key, data } = managedIvArgs(ctx, args);
      if (data.length < CBC_BLOCK) throw badIv(CBC_BLOCK);
      return decryptCbc(key, data.subarray(0, CBC_BLOCK), data.subarray(CBC_BLOCK));
    },
  },
};
