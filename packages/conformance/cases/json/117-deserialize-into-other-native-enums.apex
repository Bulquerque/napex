// JSON.deserialize into other native enums: at the top level, and as a member in another letter case and unknown.
String run(String src, Type t) {
    try { return '' + JSON.deserialize(src, t); } catch (Exception e) { return e.getTypeName() + ': ' + e.getMessage(); }
}
class H0 { public RoundingMode v; }
class H1 { public TriggerOperation v; }
class H2 { public AccessType v; }
class H3 { public Schema.DisplayType v; }
class H4 { public Schema.SoapType v; }
class H5 { public Quiddity v; }
class H6 { public JSONToken v; }
class H7 { public DomainType v; }
class H8 { public ApexPages.Severity v; }
class H9 { public Dom.XmlNodeType v; }
class H10 { public Metadata.DeployStatus v; }
class H11 { public ParentJobResult v; }
class H12 { public Cache.Visibility v; }
class H13 { public FormulaEval.FormulaReturnType v; }
class H14 { public Messaging.AttachmentRetrievalOption v; }
class H15 { public Schema.SObjectDescribeOptions v; }
class H16 { public Schema.FieldDescribeOptions v; }
System.debug('RoundingMode ' + run('"HALF_UP"', RoundingMode.class));
try { System.debug(((H0) JSON.deserialize('{"v":"half_up"}', H0.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H0) JSON.deserialize('{"v":"nope"}', H0.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('TriggerOperation ' + run('"BEFORE_INSERT"', TriggerOperation.class));
try { System.debug(((H1) JSON.deserialize('{"v":"before_insert"}', H1.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H1) JSON.deserialize('{"v":"nope"}', H1.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('AccessType ' + run('"READABLE"', AccessType.class));
try { System.debug(((H2) JSON.deserialize('{"v":"readable"}', H2.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H2) JSON.deserialize('{"v":"nope"}', H2.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('Schema.DisplayType ' + run('"STRING"', Schema.DisplayType.class));
try { System.debug(((H3) JSON.deserialize('{"v":"string"}', H3.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H3) JSON.deserialize('{"v":"nope"}', H3.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('Schema.SoapType ' + run('"ID"', Schema.SoapType.class));
try { System.debug(((H4) JSON.deserialize('{"v":"id"}', H4.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H4) JSON.deserialize('{"v":"nope"}', H4.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('Quiddity ' + run('"ANONYMOUS"', Quiddity.class));
try { System.debug(((H5) JSON.deserialize('{"v":"anonymous"}', H5.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H5) JSON.deserialize('{"v":"nope"}', H5.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('JSONToken ' + run('"START_ARRAY"', JSONToken.class));
try { System.debug(((H6) JSON.deserialize('{"v":"start_array"}', H6.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H6) JSON.deserialize('{"v":"nope"}', H6.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('DomainType ' + run('"ORG_MY_DOMAIN"', DomainType.class));
try { System.debug(((H7) JSON.deserialize('{"v":"org_my_domain"}', H7.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H7) JSON.deserialize('{"v":"nope"}', H7.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('ApexPages.Severity ' + run('"ERROR"', ApexPages.Severity.class));
try { System.debug(((H8) JSON.deserialize('{"v":"error"}', H8.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H8) JSON.deserialize('{"v":"nope"}', H8.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('Dom.XmlNodeType ' + run('"TEXT"', Dom.XmlNodeType.class));
try { System.debug(((H9) JSON.deserialize('{"v":"text"}', H9.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H9) JSON.deserialize('{"v":"nope"}', H9.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('Metadata.DeployStatus ' + run('"Succeeded"', Metadata.DeployStatus.class));
try { System.debug(((H10) JSON.deserialize('{"v":"succeeded"}', H10.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H10) JSON.deserialize('{"v":"nope"}', H10.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('ParentJobResult ' + run('"SUCCESS"', ParentJobResult.class));
try { System.debug(((H11) JSON.deserialize('{"v":"success"}', H11.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H11) JSON.deserialize('{"v":"nope"}', H11.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('Cache.Visibility ' + run('"ALL"', Cache.Visibility.class));
try { System.debug(((H12) JSON.deserialize('{"v":"all"}', H12.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H12) JSON.deserialize('{"v":"nope"}', H12.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('FormulaEval.FormulaReturnType ' + run('"STRING"', FormulaEval.FormulaReturnType.class));
try { System.debug(((H13) JSON.deserialize('{"v":"string"}', H13.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H13) JSON.deserialize('{"v":"nope"}', H13.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('Messaging.AttachmentRetrievalOption ' + run('"NONE"', Messaging.AttachmentRetrievalOption.class));
try { System.debug(((H14) JSON.deserialize('{"v":"none"}', H14.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H14) JSON.deserialize('{"v":"nope"}', H14.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('Schema.SObjectDescribeOptions ' + run('"FULL"', Schema.SObjectDescribeOptions.class));
try { System.debug(((H15) JSON.deserialize('{"v":"full"}', H15.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H15) JSON.deserialize('{"v":"nope"}', H15.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
System.debug('Schema.FieldDescribeOptions ' + run('"DEFAULT"', Schema.FieldDescribeOptions.class));
try { System.debug(((H16) JSON.deserialize('{"v":"default"}', H16.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((H16) JSON.deserialize('{"v":"nope"}', H16.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
class G { public FormulaEval.FormulaGlobal v; }
System.debug('FormulaEval.FormulaGlobal ' + run('"USER"', FormulaEval.FormulaGlobal.class));
try { System.debug(((G) JSON.deserialize('{"v":"user"}', G.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(((G) JSON.deserialize('{"v":"nope"}', G.class)).v); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', RoundingMode.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', TriggerOperation.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', AccessType.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', Schema.DisplayType.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', Schema.SoapType.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', Quiddity.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', JSONToken.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', DomainType.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', ApexPages.Severity.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', Dom.XmlNodeType.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', Metadata.DeployStatus.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', ParentJobResult.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', Cache.Visibility.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', FormulaEval.FormulaReturnType.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', Messaging.AttachmentRetrievalOption.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', Schema.SObjectDescribeOptions.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', Schema.FieldDescribeOptions.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug(JSON.deserializeStrict('{"a":1}', FormulaEval.FormulaGlobal.class)); } catch (Exception e) { System.debug(e.getMessage()); }
