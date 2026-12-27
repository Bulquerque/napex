// Crypto.sign and verify: RSA with PKCS #1 v1.5 padding and ECDSA, with DER keys (cases crypto/005 to 007 and 009).

import { createPrivateKey, createPublicKey, sign, verify, type KeyObject } from 'node:crypto';
import { ApexException, NotImplementedError, blobValue, boolean, nullArgument, type NativeContext, type NativeMethod, type Value } from '@napex/apex-model';
import { blobArg } from './blob.ts';

type Algorithm = { family: 'rsa' | 'ec'; hash: 'sha1' | 'sha256' | 'sha384' | 'sha512'; encoding: 'der' | 'plain' | 'raw' };

const rsa = (hash: Algorithm['hash']): Algorithm => ({ family: 'rsa', hash, encoding: 'der' });
const ec = (hash: Algorithm['hash'], encoding: Algorithm['encoding']): Algorithm => ({ family: 'ec', hash, encoding });

const ALGORITHMS = new Map<string, Algorithm>([
  ['rsa', rsa('sha1')],
  ['rsa-sha1', rsa('sha1')],
  ['rsa-sha256', rsa('sha256')],
  ['rsa-sha384', rsa('sha384')],
  ['rsa-sha512', rsa('sha512')],
  ['ecdsa-sha256', ec('sha256', 'der')],
  ['ecdsa-sha384', ec('sha384', 'der')],
  ['ecdsa-sha512', ec('sha512', 'der')],
  ['ecdsa-sha256-plain', ec('sha256', 'plain')],
  ['es256', ec('sha256', 'raw')],
  ['es384', ec('sha384', 'raw')],
  ['es512', ec('sha512', 'raw')],
]);

const DIGEST_INFO_BYTES = { sha1: 35, sha256: 51, sha384: 67, sha512: 83 };
const PADDING_BYTES = 11;

const CURVE_ORDERS: Record<string, string> = {
  prime256v1: 'ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551',
  secp384r1: 'ffffffffffffffffffffffffffffffffffffffffffffffffc7634d81f4372ddf581a0db248b0a77aecec196accc52973',
  secp521r1: '01fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa51868783bf2f966b7fcc0148f709a5d03bb5c9b8899c47aebb6fb71e91386409',
};

export function requireKeyUnder4k(key: Uint8Array): void {
  if (key.length >= 4096) throw new ApexException('System.SecurityException', 'Private Key should be of size less than 4k');
}

const invalidKey = () => new ApexException('System.SecurityException', 'Invalid Crypto Key');

function derElement(bytes: Uint8Array, at: number): { tag: number; start: number; end: number } | undefined {
  const first = bytes[at + 1];
  if (first === undefined) return undefined;
  const count = first < 0x80 ? 0 : first & 0x7f;
  let length = first < 0x80 ? first : 0;
  for (let i = 0; i < count; i++) length = length * 256 + bytes[at + 2 + i]!;
  const minimal = first < 0x80 || (count > 0 && bytes[at + 2] !== 0 && length >= 0x80);
  const start = at + 2 + count;
  return minimal && start + length <= bytes.length ? { tag: bytes[at]!, start, end: start + length } : undefined;
}

type KeyForm = 'pkcs8' | 'pkcs1' | 'spki';

function keyForm(ctx: NativeContext, der: Uint8Array, visibility: 'private' | 'public'): KeyForm {
  const outer = derElement(der, 0);
  if (outer?.tag !== 0x30) throw invalidKey();
  if (outer.end !== der.length) throw new NotImplementedError('Crypto with bytes after the key', ctx.loc);
  const first = derElement(der, outer.start);
  if (!first) throw invalidKey();
  if (visibility === 'public') {
    if (first.tag !== 0x30) throw invalidKey();
    return 'spki';
  }
  const second = derElement(der, first.end)?.tag;
  if (second === 0x30) return 'pkcs8';
  if (second === 0x02) return 'pkcs1';
  throw invalidKey();
}

function parsedKey(der: Uint8Array, form: KeyForm): KeyObject {
  const input = { key: Buffer.from(der), format: 'der' as const };
  try {
    return form === 'spki' ? createPublicKey({ ...input, type: form }) : createPrivateKey({ ...input, type: form });
  } catch {
    throw invalidKey();
  }
}

function keyOf(ctx: NativeContext, algorithm: Algorithm, der: Uint8Array, visibility: 'private' | 'public'): KeyObject {
  const key = parsedKey(der, keyForm(ctx, der, visibility));
  const type = key.asymmetricKeyType;
  if (type !== 'rsa' && type !== 'ec' && type !== 'ed25519') throw new NotImplementedError(`Crypto with a key of type ${type}`, ctx.loc);
  if (type !== algorithm.family) throw invalidKey();
  const { namedCurve, modulusLength } = key.asymmetricKeyDetails!;
  if (type === 'ec') {
    if (namedCurve === 'secp256k1') throw new ApexException('System.SecurityException', 'Curve not supported: secp256k1 (1.3.132.0.10)');
    if (!CURVE_ORDERS[namedCurve!]) throw new NotImplementedError(`Crypto with the curve ${namedCurve}`, ctx.loc);
  } else if (modulusLength! < 512) throw new NotImplementedError('Crypto with an RSA key under 512 bits', ctx.loc);
  return key;
}

function isDerSignature(signature: Uint8Array): boolean {
  const outer = derElement(signature, 0);
  if (outer?.tag !== 0x30 || outer.end !== signature.length) return false;
  let at = outer.start;
  for (let i = 0; i < 2; i++) {
    const number = derElement(signature, at);
    if (number?.tag !== 0x02 || number.end === number.start) return false;
    const [high, next] = [signature[number.start]!, signature[number.start + 1]!];
    if (number.end - number.start > 1 && ((high === 0 && next < 0x80) || (high === 0xff && next >= 0x80))) return false;
    at = number.end;
  }
  return at === signature.length;
}

function isPlainSignature(signature: Uint8Array, key: KeyObject): boolean {
  const order = Buffer.from(CURVE_ORDERS[key.asymmetricKeyDetails!.namedCurve!]!, 'hex');
  const size = order.length;
  return signature.length === 2 * size && [0, size].every((at) => Buffer.compare(signature.subarray(at, at + size), order) < 0);
}

function requireEncoding(algorithm: Algorithm, signature: Uint8Array, key: KeyObject): void {
  if (algorithm.family === 'rsa' || algorithm.encoding === 'raw') return;
  if (algorithm.encoding === 'der' && !isDerSignature(signature)) throw new ApexException('System.SecurityException', 'Invalid encoding for signature');
  if (algorithm.encoding === 'plain' && !isPlainSignature(signature, key)) throw new ApexException('System.SecurityException', 'error decoding signature bytes.');
}

const keyInput = (algorithm: Algorithm, key: KeyObject) =>
  algorithm.family === 'rsa' ? key : { key, dsaEncoding: algorithm.encoding === 'der' ? ('der' as const) : ('ieee-p1363' as const) };

function textArg(v: Value | undefined): string {
  if (v?.t !== 'String') throw nullArgument();
  return v.v;
}

function signatureArgs([name, ...blobs]: Value[]) {
  const algorithmName = textArg(name);
  const bytes = blobs.map(blobArg);
  return { algorithmName, algorithm: ALGORITHMS.get(algorithmName.toLowerCase()), bytes };
}

export const signatureMethods: Record<string, NativeMethod | NativeMethod[]> = {
  sign: {
    params: ['String', 'Blob', 'Blob'],
    returns: 'Blob',
    impl: (ctx: NativeContext, args: Value[]) => {
      const { algorithmName, algorithm, bytes } = signatureArgs(args);
      const [input, der] = bytes as [Uint8Array, Uint8Array];
      if (!algorithm) throw new ApexException('System.SecurityException', `Unrecognized algorithm: ${algorithmName}`);
      requireKeyUnder4k(der);
      const key = keyOf(ctx, algorithm, der, 'private');
      if (algorithm.family === 'rsa' && key.asymmetricKeyDetails!.modulusLength! / 8 < DIGEST_INFO_BYTES[algorithm.hash] + PADDING_BYTES) {
        throw new ApexException('System.SecurityException', 'java.lang.IllegalArgumentException: input data too large');
      }
      return blobValue(new Uint8Array(sign(algorithm.hash, input, keyInput(algorithm, key))));
    },
  },
  verify: [
    {
      params: ['String', 'Blob', 'Blob', 'Blob'],
      returns: 'Boolean',
      impl: (ctx: NativeContext, args: Value[]) => {
        const { algorithm, bytes } = signatureArgs(args);
        const [input, signature, der] = bytes as [Uint8Array, Uint8Array, Uint8Array];
        if (!algorithm) throw new NotImplementedError('Crypto.verify with an unknown algorithm, which fails in the org', ctx.loc);
        const key = keyOf(ctx, algorithm, der, 'public');
        requireEncoding(algorithm, signature, key);
        return boolean(verify(algorithm.hash, input, keyInput(algorithm, key), signature));
      },
    },
    {
      params: ['String', 'Blob', 'Blob', 'String'],
      returns: 'Boolean',
      impl: (ctx: NativeContext) => {
        throw new NotImplementedError('Crypto.verify with a certificate', ctx.loc);
      },
    },
  ],
};
