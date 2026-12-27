import { describe, expect, it } from 'vitest';
import { projectFolder } from '../../test/project-folder.ts';
import { openProject } from '../open/open.ts';
import { assembleRun, runScript } from './run.ts';

const FLOW = '<Flow xmlns="http://soap.sforce.com/2006/04/metadata"><processType>AutoLaunchedFlow</processType><status>Active</status></Flow>';
const project = openProject(projectFolder({ 'sfdx-project.json': JSON.stringify({ packageDirectories: [{ path: 'force-app' }], namespace: 'acme' }), 'force-app/main/default/flows/Own.flow-meta.xml': FLOW }));
const run = (namespace: string) => runScript(assembleRun(project), `Flow.Interview.createInterview('${namespace}', 'Own', new Map<String, Object>()).start();`, 'script.apex', () => {});

describe('createInterview by namespace', () => {
  it('stops with a Gap for a namespace the project has', () => {
    expect(run('Acme').notImplemented).toContain('Flow.Interview.createInterview in the namespace Acme');
  });

  it('stops with a Gap for a blank namespace of characters no recording pins down', () => {
    expect(run('\u00a0').notImplemented).toContain('Flow.Interview.createInterview in the namespace \u00a0');
  });
});
