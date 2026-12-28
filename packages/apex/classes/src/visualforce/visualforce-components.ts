// Dynamic Visualforce components, `Component.Apex.*`, `Component.Flow.Interview` and the project's `Component.c.*`: attributes, childComponents and expressions, kept and not rendered (cases tests/Tst_VfComponents, tests/Tst_VfOtherComponents, types/170, types/283).

import { ApexException, boolean, defineNativeClasses, type ApexObject, type NativeContext, type Registry, type Value } from '@napex/apex-model';
import type { ListState } from '@napex/apex-values';

export interface VisualforceComponent {
  name: string;
  attributes: { name: string; type: string }[];
}

const STANDARD: Record<string, Record<string, string>> = {
  OutputPanel: { styleClass: 'String', layout: 'String' },
  OutputText: { value: 'Object', escape: 'Boolean' },
  OutputLabel: { value: 'Object', styleClass: 'String', escape: 'Boolean', for: 'String' },
  CommandButton: { value: 'Object', styleClass: 'String', reRender: 'Object', immediate: 'Boolean', action: 'ApexPages.Action' },
  SelectList: { value: 'Object', styleClass: 'String', style: 'String', size: 'Integer', multiselect: 'Boolean' },
  SelectOptions: { value: 'Object' },
  InputTextarea: { value: 'Object', styleClass: 'String', rows: 'Integer' },
  PageBlock: { title: 'String', mode: 'String', helpTitle: 'String', tabStyle: 'String' },
};

const COLLECTED: Record<string, 'List' | 'Set'> = { 'CommandButton.reRender': 'Set', 'SelectList.value': 'List' };

const DEFAULTS: Record<string, Value> = { 'OutputText.escape': boolean(true) };

const COMPONENT = 'ApexPages.Component';
const STRING = { name: 'String', args: [] };

function collected(ctx: NativeContext, kind: 'List' | 'Set', value: Value): Value {
  if (value === null || (value.t === 'Ref' && value.v.type.name === kind)) return value;
  const out = ctx.construct({ name: kind, args: [STRING] }, []);
  ctx.call(out, 'add', [value]);
  return out;
}

const INTERVIEW = 'Component.Flow.Interview';

function raise(message: string): never {
  const refusal = new ApexException('System.VisualforceException', message);
  refusal.loc = null;
  refusal.externalEntryOnly = true;
  throw refusal;
}

function buildComponent(ctx: NativeContext, self: ApexObject) {
  if (ctx.callStack()[0]?.name === 'AnonymousBlock') raise('Visualforce Component types can only be created within a controller class for a Visualforce page.');
  self.fields.set('rendered', boolean(true));
  self.fields.set('childComponents', ctx.newObject({ name: 'List', args: [{ name: COMPONENT, args: [] }] }, { items: [], mod: 0 } satisfies ListState));
}

const declaredNames = (attributes: Record<string, string>) => new Map(Object.keys(attributes).map((a) => [a.toLowerCase(), a]));

function defineComponent(r: Registry, namespace: 'Apex' | 'c', component: string, attributes: Record<string, string>) {
  const all: Record<string, string> = { id: 'String', rendered: 'Boolean', ...attributes };
  const declared = declaredNames(all);
  const expressions = `Component.${namespace}.${component}.Expressions`;
  r.defineClass(expressions, {
    constructors: [{ params: [], impl: () => {} }],
    fields: Object.fromEntries(Object.keys(all).map((a) => [a, 'String'])),
    writeOnlyFields: Object.keys(all).filter((a) => all[a] === 'ApexPages.Action'),
  });
  const build = (ctx: NativeContext, self: ApexObject) => {
    buildComponent(ctx, self);
    for (const a of Object.keys(all)) {
      const preset = DEFAULTS[`${component}.${a}`];
      if (preset !== undefined) self.fields.set(a, preset);
    }
    self.fields.set('expressions', ctx.construct({ name: expressions, args: [] }, []));
  };
  r.defineClass(`Component.${namespace}.${component}`, {
    aliases: namespace === 'c' ? [`Component.${component}`] : [],
    superclass: COMPONENT,
    constructors: [{ params: [], impl: build }],
    fields: { ...all, childComponents: `List<${COMPONENT}>`, expressions },
    namedArgument: (ctx, self, name, value) => {
      const attribute = declared.get(name.toLowerCase());
      if (attribute === undefined) return false;
      const kind = COLLECTED[`${component}.${attribute}`];
      self.fields.set(attribute, kind ? collected(ctx, kind, value) : value);
      return true;
    },
  });
}

function defineInterview(r: Registry) {
  const fields = { id: 'String', rendered: 'Boolean', name: 'String' };
  const declared = declaredNames(fields);
  const written = (field: string, value: Value) => (field === 'name' && value === null ? raise('Invalid value for property name: null') : value);
  r.defineClass(INTERVIEW, {
    superclass: COMPONENT,
    constructors: [{ params: [], impl: buildComponent }],
    fields: { ...fields, childComponents: `List<${COMPONENT}>` },
    written: (_ctx, _self, field, value) => written(field, value),
    namedArgument: (_ctx, self, name, value) => {
      const attribute = declared.get(name.toLowerCase());
      if (attribute === undefined) return false;
      self.fields.set(attribute, written(attribute, value));
      return true;
    },
  });
}

export const visualforceComponentsOf =(components: readonly VisualforceComponent[]) =>
  defineNativeClasses({
    name: 'apex-classes/visualforce-components',
    register(r) {
      r.defineClass(COMPONENT, { namespace: 'System', fields: { childComponents: `List<${COMPONENT}>` } });
      for (const [name, attributes] of Object.entries(STANDARD)) defineComponent(r, 'Apex', name, attributes);
      defineInterview(r);
      for (const c of components) defineComponent(r, 'c', c.name, Object.fromEntries(c.attributes.map((a) => [a.name, a.type])));
    },
  });
