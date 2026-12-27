public class Sb_NsNames {
    public static void show() {
        System.debug(Sb_Ns__c.SObjectType.getDescribe().getName());
        System.debug(Sb_Ns__c.SObjectType.getDescribe().getLocalName());
        System.debug(Schema.SObjectType.Sb_Ns__c.getLocalName());
        System.debug(maxm__Sb_Ns__c.SObjectType.getDescribe().getLocalName());
        System.debug(Schema.getGlobalDescribe().get('maxm__sb_ns__c').getDescribe().getLocalName());
        System.debug(Sb_Ns__c.Val__c.getDescribe().getName());
        System.debug(Sb_Ns__c.Val__c.getDescribe().getLocalName());
        System.debug(Schema.SObjectType.Sb_Ns__c.fields.Val__c.getLocalName());
        System.debug(maxm__Sb_Ns__c.maxm__Val__c.getDescribe().getLocalName());
        System.debug(Sb_Ns__c.Name.getDescribe().getLocalName());
        System.debug(Account.SObjectType.getDescribe().getLocalName());
        System.debug(Account.Name.getDescribe().getLocalName());
    }
}
