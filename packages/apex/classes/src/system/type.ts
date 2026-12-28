// System.Type: the values `Foo.class` and Type.forName produce (cases ops/022-024).

import { formatRuntimeType, ApexException, NotImplementedError, boolean, newSObject, nullPointer, ref, defineNativeClasses, denotedType, integer, javaHash, string, typeValue, type ApexObject, type ApexType, type NativeContext, type Value } from '@napex/apex-model';


function denotes(self: Value): ApexType {
  const t = self?.t === 'Ref' ? denotedType(self.v) : undefined;
  if (!t) throw new Error('System.Type without a denoted type');
  return t;
}

const name = (self: Value) => formatRuntimeType(denotes(self));

function named(ctx: NativeContext, text: string): Value {
  const t = ctx.findType(text, { byName: true });
  if (!t && /^connectapi\./i.test(text)) throw new NotImplementedError(`type ${text}`, ctx.loc);
  return t ? typeValue(t) : null;
}

export const typeClasses = defineNativeClasses({
  name: 'apex-classes/type',
  register(r) {
    r.defineClass('Type', {
      namespace: 'System',
      statics: {
        forName: [
          {
            params: ['String'],
            returns: 'Type',
            impl: (ctx, [n]) => {
              if (n?.t !== 'String') throw nullPointer();
              if (/^flow\.interview\./i.test(n.v)) throw new ApexException('System.TypeException', `The configuration of your org has changed, please reload the page.  Missing dependent object: Class: ${n.v[0]!.toUpperCase()}${n.v.slice(1)}`);
              return named(ctx, n.v);
            },
          },
          {
            params: ['String', 'String'],
            returns: 'Type',
            impl: (ctx, [ns, n]) => {
              if (n?.t !== 'String') throw nullPointer();
              if (ns?.t === 'String' && /^connectapi$/i.test(ns.v)) throw new NotImplementedError(`Type.forName of the namespace ${ns.v}`, ctx.loc);
              if (ns?.t === 'String' && ns.v !== '' && ctx.namespaceRequired(n.v)) return named(ctx, `${ns.v}.${n.v}`);
              if (ns?.t === 'String' && ns.v !== '') return null;
              return named(ctx, n.v);
            },
          },
        ],
      },
      instance: {
        getName: { params: [], returns: 'String', impl: (_, self) => string(name(self)) },
        toString: { params: [], returns: 'String', impl: (_: NativeContext, self: Value) => string(name(self)) },
        equals: {
          params: ['Object'],
          returns: 'Boolean',
          impl: (_, self, [other]) => {
            const t = other?.t === 'Ref' ? denotedType(other.v as ApexObject) : undefined;
            return boolean(!!t && formatRuntimeType(t).toLowerCase() === name(self).toLowerCase());
          },
        },
        isAssignableFrom: {
          params: ['Type'],
          returns: 'Boolean',
          impl: (ctx, self, [other]) => {
            if (other === null || other === undefined) throw nullPointer();
            return boolean(ctx.isAssignable(denotes(self), denotes(other)));
          },
        },
        hashCode: { params: [], returns: 'Integer', impl: (_, self) => integer(javaHash(name(self))) },
        newInstance: {
          params: [],
          returns: 'Object',
          impl: (ctx, self) => {
            const t = denotes(self);
            const describe = ctx.sobject(t.name);
            if (describe) return ref(newSObject(describe));
            return ctx.newInstance(t);
          },
        },
      },
    });
  },
});
