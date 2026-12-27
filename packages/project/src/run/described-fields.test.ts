import { describe, expect, it } from 'vitest';
import { openProject } from '../open/index.ts';
import { projectFolder } from '../../test/project-folder.ts';
import { assembleRun, runScript } from './index.ts';

const listed = (...paths: string[]) => {
  const script = paths.map((p) => {
    const [object, field] = p.split('.');
    return `System.debug(${object}.getSObjectType().getDescribe().fields.getMap().containsKey('${field}'));`;
  }).join('\n');
  const result = runScript(assembleRun(openProject(projectFolder({}))), script, 'script.apex', () => {});
  expect(result).toMatchObject({ compiled: true, exception: null });
  return Object.fromEntries(paths.map((p, i) => [p, result.debug[i]!.message === 'true']));
};

describe('the fields a project describes', () => {
  it('leaves out the hidden fields no describe of an org lists', () => {
    expect(listed('RecordType.Metadata', 'RecordType.FullName', 'RecordType.IsDeleted', 'ApexClass.SymbolTable', 'CustomHelpMenuSection.Fullname')).toEqual({
      'RecordType.Metadata': false, 'RecordType.FullName': false, 'RecordType.IsDeleted': false, 'ApexClass.SymbolTable': false, 'CustomHelpMenuSection.Fullname': false,
    });
  });

  it('keeps every other field the schema marks hidden, which field-level security or a feature may have kept from the recording user', () => {
    const paths = ['Contact.HasOptedOutOfEmail', 'Contact.DoNotCall', 'Lead.CampaignId', 'Case.ProductId', 'Task.Type', 'User.UserPreferencesApexPagesDeveloperMode', 'Contact.Pronouns'];
    expect(listed(...paths)).toEqual(Object.fromEntries(paths.map((p) => [p, true])));
  });
});
