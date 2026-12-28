// JSON.deserialize of null inside a List of a class of the platform that answers with an error; Database and Approval results and SingleEmailMessage end in an internal error, so they are not here.
List<Type> types = new List<Type>{
    List<Invocable.Action.Result>.class, List<Invocable.Action.Error>.class, List<Exception>.class, List<Type>.class, List<Pattern>.class, List<AsyncOptions>.class,
    List<HttpRequest>.class, List<SelectOption>.class, List<Savepoint>.class, List<Schema.SObjectType>.class, List<Opportunity>.class,
    Map<String, Pattern>.class, Map<String, HttpRequest>.class
};
for (Integer i = 0; i < types.size(); i++) {
    try {
        System.debug(i + ' ' + JSON.deserialize(i < 11 ? '[null]' : '{"k":null}', types[i]));
    } catch (Exception e) {
        System.debug(i + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
