// System.Label: a custom label read by name (cases labels/102-106, namespaced/005).

import { programOf } from '@napex/apex-model/host';
import { ApexException, NotImplementedError, boolean, defineNativeClasses, string, type NativeContext, type Value } from '@napex/apex-model';

const OWN_LANGUAGE = new Set(['', 'en_us', 'en', 'en-us', ' es', 'xx', 'zz', 'english', 'spanish']);
const OTHER_LANGUAGE = new Set(
  'es es_es es_mx es_us es_ar fr fr_ca fr_be fr_ch de de_at de_ch it it_ch ja ko sv da fi ru no nl_nl nl_be pt_br pt_pt zh_cn zh_tw zh_hk th cs pl tr hu el bg ro vi uk in iw he id ar ar_eg hr sk sl et lv lt ms is sr en_gb en_au en_in en_ca en_ie en_sg en_za en_nz'.split(' '),
);

function argument(value: Value | undefined, position: number): string {
  if (value?.t !== 'String') throw new ApexException('System.NullPointerException', `Argument ${position} cannot be null`);
  return value.v;
}

function labelAt(ctx: NativeContext, namespaceArg: Value | undefined, nameArg: Value | undefined): { key: string; text: string } {
  const name = argument(nameArg, 2);
  const namespace = namespaceArg?.t === 'String' && namespaceArg.v.trim() !== '' ? namespaceArg.v : '';
  if (namespace !== namespace.trim()) throw new NotImplementedError('a custom label namespace with spaces around it', ctx.loc);
  if (/^site$/i.test(namespace) || /^site\./i.test(name)) throw new NotImplementedError('a platform site label read by name', ctx.loc);
  const program = programOf(ctx);
  const written = name.toLowerCase();
  const dotted = written.includes('.');
  const found = (key: string): { key: string; text: string } | undefined => {
    const text = program.customLabel(key);
    return text === undefined ? undefined : { key: key.toLowerCase(), text };
  };
  const caller = ctx.callerNamespace()?.toLowerCase();
  const project = program.projectNamespace()?.toLowerCase();
  const asked = namespace.toLowerCase();
  if (!dotted && (asked === '' || asked === caller || asked === project)) {
    const own = caller && found(`${caller}.${written}`);
    if (own) return own;
    const unprefixed = found(written);
    if (unprefixed) {
      if (caller && caller !== project) throw new NotImplementedError("a package's code reading a custom label outside the package by name", ctx.loc);
      return unprefixed;
    }
  } else if (!dotted && found(`${asked}.${written}`)) {
    throw new NotImplementedError('a custom label of another namespace read by name', ctx.loc);
  }
  throw new ApexException('System.InvalidParameterValueException', `Invalid or non-existent label: ${name}`);
}

function requireRecordedTranslation(ctx: NativeContext, key: string): void {
  if (programOf(ctx).labelTranslated(key)) throw new NotImplementedError('a translated custom label, or one not written in en_US, asked for a language', ctx.loc);
}

function askedIn(ctx: NativeContext, [namespace, name, language]: readonly Value[]): { code: string; key: string; text: string } {
  argument(name, 2);
  const code = argument(language, 3).toLowerCase();
  return { code, ...labelAt(ctx, namespace, name) };
}

function requireRecordedLanguage(ctx: NativeContext, method: string, code: string): void {
  if (!OWN_LANGUAGE.has(code) && !OTHER_LANGUAGE.has(code)) throw new NotImplementedError(`Label.${method} for the language '${code}'`, ctx.loc);
}

export const labelClasses = defineNativeClasses({
  name: 'apex-classes/label',
  register(r) {
    r.defineClass('Label', {
      namespace: 'System',
      statics: {
        get: [
          { params: ['String', 'String'], returns: 'String', impl: (ctx, [namespace, name]) => string(labelAt(ctx, namespace, name).text) },
          {
            params: ['String', 'String', 'String'],
            returns: 'String',
            impl: (ctx, args) => {
              const { code, key, text } = askedIn(ctx, args);
              if (code !== '' && code !== 'en_us') requireRecordedTranslation(ctx, key);
              requireRecordedLanguage(ctx, 'get', code);
              return string(text);
            },
          },
        ],
        translationExists: [
          {
            params: ['String', 'String', 'String'],
            returns: 'Boolean',
            impl: (ctx, args) => {
              const { code, key } = askedIn(ctx, args);
              requireRecordedTranslation(ctx, key);
              requireRecordedLanguage(ctx, 'translationExists', code);
              return boolean(OWN_LANGUAGE.has(code));
            },
          },
        ],
      },
    });
  },
});
