// The lookups of standard objects, as a Minimum Access user sees them: those that need a field permission, and those that object access alone opens. A lookup to one object the user may not read is closed to them either way (case tests/Tst_StandardLookups).

type Lookups = readonly [granted: string, open: string];

const STAMPS = 'CreatedById LastModifiedById';
const OWNED = `${STAMPS} OwnerId`;

const LOOKUPS: Readonly<Record<string, Lookups>> = {
  Account: ['DandbCompanyId OperatingHoursId ParentId', `${OWNED} MasterRecordId`],
  Asset: ['AccountId AssetProvidedById AssetServicedById ContactId LocationId Product2Id', `${OWNED} ParentId RootAssetId`],
  Campaign: ['ParentId', `${OWNED} CampaignMemberRecordTypeId`],
  Case: ['AccountId AssetId AssetWarrantyId BusinessHoursId ContactId EntitlementId ParentId ProductId ServiceContractId', `${OWNED} MasterRecordId`],
  Contact: ['AccountId ReportsToId', `${OWNED} MasterRecordId IndividualId`],
  Contract: ['ActivatedById CompanySignedId CustomerSignedId Pricebook2Id', `${OWNED} AccountId`],
  Event: ['WhatId WhoId', `${OWNED} AccountId RecurrenceActivityId`],
  Lead: ['DandbCompanyId', `${OWNED} MasterRecordId IndividualId ConvertedAccountId ConvertedContactId ConvertedOpportunityId`],
  Opportunity: ['AccountId ContractId', `${OWNED} CampaignId ContactId LastAmountChangedHistoryId LastCloseDateChangedHistoryId Pricebook2Id`],
  Order: ['ActivatedById BillToContactId CompanyAuthorizedById CustomerAuthorizedById OpportunityId ShipToContactId', `${OWNED} AccountId ContractId OriginalOrderId Pricebook2Id`],
  Pricebook2: ['', STAMPS],
  Product2: ['ExternalDataSourceId SellerId SourceProductId', STAMPS],
  Solution: ['', OWNED],
  Task: ['WhatId WhoId', `${OWNED} AccountId RecurrenceActivityId`],
};

const has = (fields: string, name: string) => fields.split(' ').includes(name);

export function needsPermission(object: string, field: string): boolean | undefined {
  if (field === 'RecordTypeId') return false;
  const listed = LOOKUPS[object];
  if (!listed) return undefined;
  if (has(listed[0], field)) return true;
  return has(listed[1], field) ? false : undefined;
}

export const hasRecordedLookups = (object: string): boolean => object in LOOKUPS;
