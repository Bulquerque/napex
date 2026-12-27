// JSON.serialize of a custom object's DescribeSObjectResult: bare, in a map and a class, without nulls and pretty. Each org gives its own key prefix; the recorder writes it as org-data has it.
class Holder {
  public Schema.DescribeSObjectResult described;
  public String after;
}
void show(String label, Object v) {
  System.debug(label + ' -> ' + JSON.serialize(v));
  System.debug(label + ' no nulls -> ' + JSON.serialize(v, true));
  System.debug(label + ' pretty -> ' + JSON.serializePretty(v).replace('\n', '\\n'));
}
Schema.DescribeSObjectResult d = Sb_Child__c.SObjectType.getDescribe();
show('bare', d);
show('map', new Map<String, Object>{ 'd' => d });
Holder h = new Holder();
h.described = d;
show('class', h);
