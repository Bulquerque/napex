// Custom labels: reading `*.labels-meta.xml` from source folders (docs/explanation/design/project.md keeps the schema out of it).

import { PLATFORM_LABELS } from './platform-labels.ts';
import { childText, childrenNamed, parseXml, type SourceFolder } from '@napex/schema';

export function parseLabels(xml: string): Map<string, string> {
  const out = new Map<string, string>();
  for (const label of childrenNamed(parseXml(xml), 'labels')) {
    const name = childText(label, 'fullName')?.trim();
    if (name) out.set(name.toLowerCase(), childText(label, 'value') ?? '');
  }
  return out;
}

export function readLabels(sources: readonly SourceFolder[]): Map<string, string> {
  const out = new Map<string, string>(PLATFORM_LABELS);
  for (const { tree, namespace } of sources) {
    const prefix = namespace ? `${namespace.toLowerCase()}.` : '';
    for (const file of tree.files('labels')) for (const [k, v] of parseLabels(file.text())) out.set(prefix + k, v);
  }
  return out;
}

export function readTranslatedLabels(sources: readonly SourceFolder[]): Set<string> {
  const out = new Set<string>();
  for (const { tree, namespace } of sources) {
    const prefix = namespace ? `${namespace.toLowerCase()}.` : '';
    const add = (name: string | undefined): void => void (name && out.add(prefix + name.trim().toLowerCase()));
    for (const file of tree.files('labels')) {
      for (const label of childrenNamed(parseXml(file.text()), 'labels')) {
        if ((childText(label, 'language')?.trim() || 'en_US') !== 'en_US') add(childText(label, 'fullName'));
      }
    }
    for (const file of tree.files('translations')) {
      for (const label of childrenNamed(parseXml(file.text()), 'customLabels')) add(childText(label, 'name'));
    }
  }
  return out;
}
