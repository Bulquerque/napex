// Crypto (cases crypto/*, encoding/005-009): random numbers, digests and MACs.
import { createHash, createHmac, randomBytes, randomUUID } from 'node:crypto';
import { blobArg } from './blob.ts';
import { cipherMethods } from './crypto-cipher.ts';
import { requireKeyUnder4k, signatureMethods } from './crypto-signature.ts';
import { ApexException, NotImplementedError, blobValue, boolean, defineNativeClasses, integer, long, nullArgument, string, type NativeContext, type Value } from '@napex/apex-model';


function digestName(name: string): string | undefined {
  const n = name.toLowerCase();
  if (n === 'md5') return 'md5';
  const sha = /^sha-?(1|224|256|384|512)$/.exec(n);
  if (sha) return `sha${sha[1]}`;
  const sha3 = /^sha3-(224|256|384|512)$/.exec(n);
  return sha3 ? `sha3-${sha3[1]}` : undefined;
}

function macOf(name: string, data: Uint8Array, key: Uint8Array): Uint8Array {
  const digest = /^hmac-?(md5|sha(?:1|224|256|384|512)|sha3-(?:224|256|384|512))$/i.exec(name)?.[1];
  const node = digest === undefined ? undefined : digestName(digest);
  if (!node) throw new ApexException('System.SecurityException', `Algorithm ${name} not available`);
  if (key.length === 0) throw new ApexException('System.SecurityException', 'Empty key');
  requireKeyUnder4k(key);
  return new Uint8Array(createHmac(node, key).update(data).digest());
}

const uuidOf = (v: Value | undefined) => (v?.t === 'Ref' && v.v.type.name === 'UUID' ? (v.v.native as { text: string }).text : undefined);
const UUID_FORMAT = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

const uuidHash = (text: string): number => text.replaceAll('-', '').match(/.{8}/g)!.reduce((h, word) => h ^ parseInt(word, 16), 0);

export const cryptoClasses = defineNativeClasses({
  name: 'apex-classes/crypto',
  register(r) {
    r.defineClass('UUID', {
      json: (_, self) => string((self.native as { text: string }).text),
      namespace: 'System',
      statics: {
        randomUUID: [{ params: [], returns: 'UUID', impl: (ctx: NativeContext) => ctx.newObject({ name: 'UUID', args: [] }, { text: randomUUID() }) }],
        fromString: [
          {
            params: ['String'],
            returns: 'UUID',
            impl: (ctx: NativeContext, [text]: Value[]) => {
              if (text?.t !== 'String' || !UUID_FORMAT.test(text.v)) throw new NotImplementedError('UUID.fromString of null or a malformed text', ctx.loc);
              return ctx.newObject({ name: 'UUID', args: [] }, { text: text.v.toLowerCase() });
            },
          },
        ],
      },
      instance: {
        toString: { params: [], returns: 'String', impl: (_: NativeContext, self: Value) => string(uuidOf(self)!) },
        equals: { params: ['Object'], returns: 'Boolean', impl: (_: NativeContext, self: Value, [o]: Value[]) => boolean(uuidOf(o) === uuidOf(self)) },
        hashCode: { params: [], returns: 'Integer', impl: (_: NativeContext, self: Value) => integer(uuidHash(uuidOf(self)!)) },
      },
    });
    r.defineClass('Crypto', {
      namespace: 'System',
      statics: {
        getRandomInteger: [{ params: [], returns: 'Integer', impl: (_: NativeContext) => integer(randomBytes(4).readInt32BE()) }],
        generateDigest: [
          {
            params: ['String', 'Blob'],
            returns: 'Blob',
            impl: (_: NativeContext, [alg, data]: Value[]) => {
              if (alg === null || alg === undefined || data === null || data === undefined) throw nullArgument();
              const name = (alg as { v: string }).v;
              const node = digestName(name);
              if (!node) throw new ApexException('System.SecurityException', `${name} MessageDigest not available`);
              return blobValue(new Uint8Array(createHash(node).update(blobArg(data)).digest()));
            },
          },
        ],
        generateMac: [
          {
            params: ['String', 'Blob', 'Blob'],
            returns: 'Blob',
            impl: (_: NativeContext, [alg, data, key]: Value[]) => {
              if (alg === null || alg === undefined || data === null || data === undefined || key === null || key === undefined) throw nullArgument();
              return blobValue(macOf((alg as { v: string }).v, blobArg(data), blobArg(key)));
            },
          },
        ],
        verifyHMAC: [
          {
            params: ['String', 'Blob', 'Blob', 'Blob'],
            returns: 'Boolean',
            impl: (_: NativeContext, [alg, data, key, mac]: Value[]) => {
              if (alg?.t !== 'String') throw nullArgument();
              const [input, secret, expected] = [blobArg(data), blobArg(key), blobArg(mac)];
              return boolean(Buffer.from(macOf(alg.v, input, secret)).equals(expected));
            },
          },
        ],
        generateAesKey: [
          {
            params: ['Integer'],
            returns: 'Blob',
            impl: (_: NativeContext, [size]: Value[]) => {
              if (size === null || size === undefined) throw nullArgument();
              const bits = (size as { v: number }).v;
              if (bits !== 128 && bits !== 192 && bits !== 256) {
                throw new ApexException('System.InvalidParameterValueException', 'Invalid size for AES key generation (must be 128, 192, or 256)');
              }
              return blobValue(new Uint8Array(randomBytes(bits / 8)));
            },
          },
        ],
        ...cipherMethods,
        ...signatureMethods,
        getRandomLong: [{ params: [], returns: 'Long', impl: (_: NativeContext) => long(randomBytes(8).readBigInt64BE()) }],
      },
    });
  },
});
