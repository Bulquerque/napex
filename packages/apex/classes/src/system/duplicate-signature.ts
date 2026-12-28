// System.QueueableDuplicateSignature and its Builder. A signature is a view of its builder's parts, read at each enqueue (cases async/031 to async/037).

import { ApexException, NotImplementedError, string, type ApexObject, type NativeContext, type Registry, type Value } from '@napex/apex-model';

interface Part {
  hex: string;
  text: string;
  quoted: boolean;
}

const BUILDER = 'System.QueueableDuplicateSignature.Builder';
const SIGNATURE = 'System.QueueableDuplicateSignature';

type Native = { parts: Part[] } | { builder: Value };

function partsOf(self: Value): Part[] {
  const held = (self as { v: ApexObject }).v.native as Native;
  return 'parts' in held ? held.parts : partsOf(held.builder);
}

const joinedHex = (parts: Part[]): string => parts.map((p) => p.hex).join('');

export const signatureKey = (signature: Value): string => joinedHex(partsOf(signature));

const refused = (what: string): ApexException => new ApexException('System.InvalidParameterValueException', `Cannot add ${what} to a deduplication signature`);

const utf8 = (text: string): string => Buffer.from(text.replace(/\p{Surrogate}/gu, '?'), 'utf8').toString('hex');

function textPart(_: NativeContext, value: string): Part {
  if (value === '') throw refused('an empty string');
  return { hex: utf8(value), text: value, quoted: true };
}

function idPart(_: NativeContext, value: string): Part {
  const id = value.slice(0, 15);
  return { hex: utf8(id), text: id, quoted: false };
}

function integerPart(_: NativeContext, value: string): Part {
  const bytes = Buffer.alloc(4);
  bytes.writeInt32BE(Number(value));
  return { hex: bytes.toString('hex'), text: value, quoted: false };
}

function literal(ctx: NativeContext, { text, quoted }: Part): string {
  if (!quoted) return text;
  if (/\p{Cc}/u.test(text)) throw new NotImplementedError('QueueableDuplicateSignature.toString() of a text with a control character', ctx.loc);
  return `'${text.replace(/[\\']/g, '\\$&')}'`;
}

const described = (parts: Part[]): string => `Builder:[bytesConsumed=${joinedHex(parts).length / 2}, signature=(${parts.map((p) => p.text).join(', ')})]`;

export function defineSignatures(r: Registry): void {
  const add = (apex: string, part: (ctx: NativeContext, value: string) => Part) => ({
    params: [apex],
    returns: BUILDER,
    impl: (ctx: NativeContext, self: Value, [v]: Value[]) => {
      if (v === null || v === undefined) throw refused('null');
      partsOf(self).push(part(ctx, ctx.toString(v)));
      return self;
    },
  });
  r.defineClass('QueueableDuplicateSignature', {
    namespace: 'System',
    statics: { Builder: { params: [], returns: BUILDER, impl: (ctx) => ctx.newObject({ name: BUILDER, args: [] }, { parts: [] as Part[] }) } },
    copy: (_, self, copy) => ({ builder: copy((self.native as { builder: Value }).builder) }),
    instance: { toString: { params: [], returns: 'String', impl: (ctx: NativeContext, self: Value) => string(partsOf(self).map((p) => literal(ctx, p)).join('_')) } },
  });
  r.defineClass('QueueableDuplicateSignature.Builder', {
    namespace: 'System',
    namespaceRequired: true,
    copy: (_, self) => ({ parts: [...(self.native as { parts: Part[] }).parts] }),
    constructors: [{ params: [], impl: (_, self) => void (self.native = { parts: [] as Part[] }) }],
    instance: {
      toString: { params: [], returns: 'String', impl: (_: NativeContext, self: Value) => string(described(partsOf(self))) },
      addId: add('Id', idPart),
      addInteger: add('Integer', integerPart),
      addString: add('String', textPart),
      build: { params: [], returns: SIGNATURE, impl: (ctx, self) => ctx.newObject({ name: SIGNATURE, args: [] }, { builder: self }) },
    },
  });
}
