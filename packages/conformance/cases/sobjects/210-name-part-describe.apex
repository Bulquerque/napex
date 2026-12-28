// switch: middleNames, nameSuffixes
for (SObjectType t : new List<SObjectType>{ Contact.SObjectType, Lead.SObjectType, User.SObjectType }) {
    Map<String, SObjectField> fields = t.getDescribe().fields.getMap();
    for (String name : new List<String>{ 'Name', 'MiddleName', 'Suffix' }) {
        DescribeFieldResult d = fields.get(name).getDescribe();
        System.debug(d.getName() + '|' + d.getLabel() + '|' + d.getType() + '|' + d.getLength() + '|' + d.isNillable() + '|' + d.isCreateable() + '|' + d.isUpdateable() + '|' + d.isFilterable() + '|' + d.isSortable() + '|' + d.isNameField());
    }
}
