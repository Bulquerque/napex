import type { MetadataRow, OrgRun } from './run/run-state.ts';

export function metadataRows({ host, loadedMetadata }: OrgRun, type: string): readonly MetadataRow[] {
  const loaded = loadedMetadata.get(type);
  return loaded ? [...host.customMetadata(type), ...loaded] : host.customMetadata(type);
}
