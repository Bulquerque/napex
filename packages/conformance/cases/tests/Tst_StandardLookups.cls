// Which lookups of standard objects a Minimum Access user with object read and no field permission may read, and what a query of one is told.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_StandardLookups {
    static User reader(String alias, List<String> granted) {
        return reader(alias, granted, new List<String>{ 'Account', 'Contact', 'Case', 'Opportunity', 'Lead', 'Campaign', 'Asset', 'Contract', 'Order', 'Product2' });
    }

    static User reader(String alias, List<String> granted, List<String> readable) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Qsl', Alias = alias, Email = alias + '@example.com', Username = alias + '.qsl@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            PermissionSet s = new PermissionSet(Label = alias, Name = 'Sb_Qsl_' + alias);
            insert s;
            List<ObjectPermissions> objects = new List<ObjectPermissions>();
            for (String o : readable) {
                objects.add(new ObjectPermissions(ParentId = s.Id, SobjectType = o, PermissionsRead = true));
            }
            insert objects;
            insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = s.Id);
            List<FieldPermissions> fields = new List<FieldPermissions>();
            for (String f : granted) fields.add(new FieldPermissions(ParentId = s.Id, SobjectType = f.substringBefore('.'), Field = f, PermissionsRead = true));
            insert fields;
        }
        return u;
    }

    static String asked(String soql) {
        try {
            Database.query(soql, AccessLevel.USER_MODE);
            return 'ran';
        } catch (QueryException e) {
            String message = e.getMessage();
            String kind = message.startsWith('No such column') ? 'no column ' + message.substringBetween('\'') : message.startsWith('Didn\'t understand relationship') ? 'no relationship ' + message.substringBetween('\'') : message;
            return kind + ' ' + e.getInaccessibleFields();
        } catch (Exception e) {
            return e.getTypeName() + ' ' + e.getMessage();
        }
    }

    static void report(String name, String fields) {
        User u = reader('qsl' + name.left(5), new List<String>());
        List<String> out = new List<String>();
        System.runAs(u) {
            Map<String, Schema.SObjectField> described = Schema.getGlobalDescribe().get(name).getDescribe().fields.getMap();
            for (String f : fields.split(' ')) {
                if (!described.containsKey(f)) {
                    out.add(f + ' absent');
                    continue;
                }
                Schema.DescribeFieldResult d = described.get(f).getDescribe();
                out.add(f + ' accessible=' + d.isAccessible() + ' permissionable=' + d.isPermissionable() + ' alone: ' + asked('SELECT ' + f + ' FROM ' + name));
                if (f == 'ExternalDataSourceId' || (name == 'Opportunity' && f == 'ContactId')) continue;
                String relationship = d.getRelationshipName();
                String column = String.valueOf(d.getReferenceTo()[0]) == 'Case' ? 'CaseNumber' : String.valueOf(d.getReferenceTo()[0]) == 'Contract' ? 'ContractNumber' : String.valueOf(d.getReferenceTo()[0]) == 'Order' ? 'OrderNumber' : 'Name';
                out.add(f + ' through: ' + asked('SELECT ' + relationship + '.' + column + ' FROM ' + name));
            }
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest static void accountLookups() {
        report('Account', 'ParentId DandbCompanyId OperatingHoursId OwnerId');
    }
    @IsTest static void contactLookups() {
        report('Contact', 'AccountId ReportsToId OwnerId');
    }
    @IsTest static void caseLookups() {
        report('Case', 'ContactId AccountId AssetId ParentId');
    }
    @IsTest static void opportunityLookups() {
        report('Opportunity', 'AccountId CampaignId Pricebook2Id ContactId');
    }
    @IsTest static void leadLookups() {
        report('Lead', 'DandbCompanyId');
    }
    @IsTest static void campaignLookups() {
        report('Campaign', 'ParentId');
    }
    @IsTest static void assetLookups() {
        report('Asset', 'ContactId AccountId Product2Id LocationId AssetProvidedById AssetServicedById');
    }
    @IsTest static void contractLookups() {
        report('Contract', 'Pricebook2Id CompanySignedId CustomerSignedId ActivatedById AccountId');
    }
    @IsTest static void orderLookups() {
        report('Order', 'CustomerAuthorizedById CompanyAuthorizedById BillToContactId ShipToContactId ActivatedById AccountId');
    }
    @IsTest static void product2Lookups() {
        report('Product2', 'ExternalDataSourceId');
    }
    @IsTest static void taskLookups() {
        report('Task', 'WhoId WhatId OwnerId');
    }
    @IsTest static void eventLookups() {
        report('Event', 'WhoId WhatId OwnerId');
    }

    @IsTest static void granted() {
        User u = reader('qslgrant', new List<String>{ 'Account.ParentId', 'Contact.ReportsToId', 'Account.OperatingHoursId', 'Case.ParentId' });
        List<String> out = new List<String>();
        System.runAs(u) {
            for (String soql : new List<String>{ 'SELECT ParentId, Parent.Name FROM Account', 'SELECT ReportsTo.Name FROM Contact', 'SELECT OperatingHoursId FROM Account', 'SELECT OperatingHours.Name FROM Account', 'SELECT Parent.CaseNumber FROM Case' }) {
                out.add(soql + ': ' + asked(soql));
            }
        }
        Assert.fail(String.join(out, ' | '));
    }

    static void opened(String alias, List<String> objects) {
        User u = reader(alias, new List<String>(), new List<String>{ 'Account', 'Contact', 'Case', 'Opportunity', 'Lead', 'Campaign', 'Asset', 'Contract', 'Order', 'Product2', 'Solution', 'Pricebook2' });
        List<String> out = new List<String>();
        System.runAs(u) {
            for (String entry : objects) {
                String name = entry.substringBefore(' ');
                Map<String, Schema.SObjectField> described = Schema.getGlobalDescribe().get(name).getDescribe().fields.getMap();
                for (String f : entry.substringAfter(' ').split(' ')) {
                    out.add(name + '.' + f + ' ' + described.get(f).getDescribe().isAccessible());
                }
            }
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest static void openedOfAccountContactLead() {
        opened('qslopa', new List<String>{
            'Account CreatedById LastModifiedById OwnerId MasterRecordId',
            'Campaign CreatedById LastModifiedById OwnerId CampaignMemberRecordTypeId',
            'Case CreatedById LastModifiedById OwnerId MasterRecordId',
            'Contact CreatedById LastModifiedById OwnerId MasterRecordId IndividualId',
            'Lead CreatedById LastModifiedById OwnerId MasterRecordId IndividualId ConvertedAccountId ConvertedContactId ConvertedOpportunityId',
            'Product2 CreatedById LastModifiedById',
            'Pricebook2 CreatedById LastModifiedById',
            'Solution CreatedById LastModifiedById OwnerId'
        });
    }

    @IsTest static void openedOfOpportunityAssetContract() {
        opened('qslopb', new List<String>{
            'Asset CreatedById LastModifiedById OwnerId ParentId RootAssetId',
            'Contract CreatedById LastModifiedById OwnerId AccountId',
            'Event CreatedById LastModifiedById OwnerId AccountId RecurrenceActivityId',
            'Opportunity CreatedById LastModifiedById OwnerId CampaignId ContactId LastAmountChangedHistoryId LastCloseDateChangedHistoryId Pricebook2Id',
            'Order CreatedById LastModifiedById OwnerId AccountId ContractId OriginalOrderId Pricebook2Id',
            'Task CreatedById LastModifiedById OwnerId AccountId RecurrenceActivityId'
        });
    }

    @IsTest static void lookupsOfFeatures() {
        User u = reader('qslfeat', new List<String>());
        List<String> out = new List<String>();
        System.runAs(u) {
            for (String lookup : new List<String>{ 'Case.AssetWarrantyId', 'Case.BusinessHoursId', 'Case.EntitlementId', 'Case.ProductId', 'Case.ServiceContractId', 'Product2.SellerId', 'Product2.SourceProductId', 'Opportunity.ContractId', 'Order.OpportunityId' }) {
                out.add(lookup + ': ' + asked('SELECT ' + lookup.substringAfter('.') + ' FROM ' + lookup.substringBefore('.')));
            }
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest static void campaignOfOpportunityWithoutCampaignRead() {
        User u = reader('qslcmp', new List<String>(), new List<String>{ 'Account', 'Opportunity' });
        List<String> out = new List<String>();
        System.runAs(u) {
            for (String soql : new List<String>{ 'SELECT CampaignId FROM Opportunity', 'SELECT Campaign.Name FROM Opportunity', 'SELECT AccountId FROM Opportunity', 'SELECT ContactId FROM Opportunity' }) {
                out.add(soql + ': ' + asked(soql));
            }
        }
        Assert.fail(String.join(out, ' | '));
    }
}
