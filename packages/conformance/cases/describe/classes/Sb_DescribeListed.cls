public class Sb_DescribeListed {
    public static void show() {
        for (String path : new List<String>{ 'RecordType.Metadata', 'RecordType.FullName', 'RecordType.IsDeleted', 'RecordType.Name', 'ApexClass.SymbolTable', 'ApexClass.Metadata', 'Profile.Metadata', 'Profile.ProfileKey', 'StaticResource.Metadata', 'ApexLog.Body', 'AsyncApexJob.State', 'NamedCredential.Password', 'NamedCredential.Metadata', 'EntityDefinition.Metadata', 'FieldDefinition.FullName' }) {
            List<String> parts = path.split('\\.');
            Schema.SObjectField field = Schema.getGlobalDescribe().get(parts[0]).getDescribe().fields.getMap().get(parts[1]);
            if (field == null) {
                System.debug(path + ' not listed');
                continue;
            }
            Schema.DescribeFieldResult f = field.getDescribe();
            System.debug(path + ' listed ' + f.getType() + ' ' + f.getSoapType() + ' ' + f.isAccessible());
        }
    }
}
