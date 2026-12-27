// Schema.FieldDescribeOptions: its values in order, its names with and without the namespace, valueOf and an unknown or null name.
for (Schema.FieldDescribeOptions o : Schema.FieldDescribeOptions.values()) {
    System.debug(o.ordinal() + ' ' + o.name() + ' ' + String.valueOf(o));
}
for (FieldDescribeOptions o : FieldDescribeOptions.values()) {
    System.debug(o);
}
FieldDescribeOptions bare = Schema.FieldDescribeOptions.DEFAULT;
System.debug(bare == FieldDescribeOptions.DEFAULT);
System.debug(FieldDescribeOptions.valueOf('full_describe'));
Object boxed = bare;
System.debug(boxed instanceof Schema.FieldDescribeOptions);
System.debug(boxed instanceof Schema.SObjectDescribeOptions);
try {
    System.debug(FieldDescribeOptions.valueOf('FULL'));
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
try {
    System.debug(FieldDescribeOptions.valueOf(null));
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
