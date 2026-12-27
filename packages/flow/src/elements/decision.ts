// Flow runner: the Decision element, which goes on along the connector of the first rule whose conditions hold, or the default one.

import { childText, childrenNamed, type FlowElement } from '@napex/schema';
import { boolean } from '@napex/apex-model';
import type { Build, Element } from '../running/compiled.ts';
import { compileConditions } from '../resources/conditions.ts';

export function compileDecision(b: Build, el: FlowElement): Element {
  const rules = childrenNamed(el.node, 'rules').map((rule) => ({ holds: compileConditions(b, el.name, rule), next: b.link(rule), outcome: b.outcomeSlot(childText(rule, 'name') ?? '') }));
  const otherwise = b.link(el.node, 'defaultConnector');
  return {
    name: el.name,
    run(fr) {
      const rule = rules.find((r) => r.holds(fr));
      if (rule?.outcome !== undefined) fr.slots[rule.outcome] = boolean(true);
      return rule ? rule.next() : otherwise();
    },
  };
}
