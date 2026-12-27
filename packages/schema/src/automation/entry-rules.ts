// Assignment, auto-response and escalation rules and entitlement processes from source: the active ones of each object, with the criteria of their entries (docs/explanation/design/saves.md).

import type { EntitlementProcess, EntryRule } from '@napex/apex-model';
import type { SwitchedOff } from '../layering/layering.ts';
import { qualify } from '../layering/namespace.ts';
import type { SourceTree } from '../source/source-tree.ts';
import { childText, childrenNamed } from '../source/xml.ts';
import { ruleName } from './rules.ts';
import { criteriaOf } from './workflow-source.ts';

const RULE_TAGS = { assignmentRules: 'assignmentRule', autoResponseRules: 'autoResponseRule', escalationRules: 'escalationRule' } as const;

type EntryRules = Partial<Record<keyof typeof RULE_TAGS, readonly EntryRule[]>>;

export function entryRulesUnder(tree: SourceTree, namespace: string | undefined, off: SwitchedOff): Map<string, EntryRules> {
  const out = new Map<string, EntryRules>();
  for (const kind of Object.keys(RULE_TAGS) as (keyof typeof RULE_TAGS)[]) {
    for (const file of tree.files(kind)) {
      const object = qualify(namespace, file.name);
      const active = childrenNamed(file.xml(), RULE_TAGS[kind]).flatMap((rule): EntryRule[] => {
        const name = ruleName(namespace, childText(rule, 'fullName') ?? '');
        if (childText(rule, 'active') === 'true') return [{ name, entries: childrenNamed(rule, 'ruleEntry').map(criteriaOf) }];
        off(object, kind, name);
        return [];
      });
      const held = out.get(object) ?? {};
      if (active.length) out.set(object, { ...held, [kind]: [...(held[kind] ?? []), ...active] });
    }
  }
  return out;
}

export function entitlementProcessesUnder(tree: SourceTree, namespace: string | undefined, off: SwitchedOff): Map<string, EntitlementProcess[]> {
  const out = new Map<string, EntitlementProcess[]>();
  for (const file of tree.files('entitlementProcess')) {
    const xml = file.xml();
    const object = childText(xml, 'SObjectType') ?? 'Case';
    const name = ruleName(namespace, childText(xml, 'name') ?? file.name);
    if (childText(xml, 'active') === 'true') out.set(object, [...(out.get(object) ?? []), { name }]);
    else off(object, 'entitlementProcesses', name);
  }
  return out;
}
