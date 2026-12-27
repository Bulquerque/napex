import { readFileSync } from 'node:fs';
import { join } from 'node:path';

export const SFDX_PROJECT_FILE = 'sfdx-project.json';

export interface SfdxProject {
  packageDirectories: { path: string; default?: boolean }[];
  namespace?: string;
  sourceApiVersion?: string;
}

export function readSfdxProject(root: string): SfdxProject {
  const written = JSON.parse(readFileSync(join(root, SFDX_PROJECT_FILE), 'utf8')) as Partial<SfdxProject>;
  return { ...written, packageDirectories: (written.packageDirectories ?? []).map((d) => ({ ...d, path: d.path.replaceAll('\\', '/') })) };
}
