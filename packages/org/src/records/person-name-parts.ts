// The objects whose Name is composed of name parts, and the parts an org joins into it, in order (cases sobjects/207-212).

export const PERSON_NAME_PARTS: ReadonlyMap<string, readonly string[]> = new Map([
  ['Contact', ['firstname', 'middlename', 'lastname', 'suffix']],
  ['Lead', ['firstname', 'middlename', 'lastname', 'suffix']],
  ['User', ['firstname', 'lastname']],
]);
