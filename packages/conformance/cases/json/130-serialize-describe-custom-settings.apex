// The describe JSON of custom objects whose settings differ: activities, field history, and the sharing models. Child relationships are cut; each org gives a custom object its own key prefix, so as the getKeyPrefix cases do, only its length shows.
Map<String, Schema.SObjectType> all = Schema.getGlobalDescribe();
for (String name : new List<String>{ 'Sb_Parent__c', 'Sb_Hist__c', 'Sb_Child__c', 'Sb_Readonly__c', 'Sb_Filt__c', 'Sb_Wf__c' }) {
  String json = JSON.serialize(all.get(name).getDescribe(), true);
  String cut = json.substringBefore('"childRelationships":[') + json.substring(json.indexOf('"compactLayoutable"'));
  System.debug(name + ' -> ' + cut.replaceAll('("keyPrefix":)"a\\w{2}"', '$1"***"'));
}
