// A failed cast to a class of static methods only names a Java object, whose hash differs on every run.
Object o = new List<String>();
Object x;
try { x = (System.ApexPages) o; System.debug('ApexPages | ok'); } catch (TypeException e) { System.debug('ApexPages | ' + e.getMessage().substringBefore('@')); }
try { x = (System.Database) o; System.debug('Database | ok'); } catch (TypeException e) { System.debug('Database | ' + e.getMessage().substringBefore('@')); }
try { x = (System.EventBus) o; System.debug('EventBus | ok'); } catch (TypeException e) { System.debug('EventBus | ' + e.getMessage().substringBefore('@')); }
try { x = (System.Limits) o; System.debug('Limits | ok'); } catch (TypeException e) { System.debug('Limits | ' + e.getMessage().substringBefore('@')); }
try { x = (System.Messaging) o; System.debug('Messaging | ok'); } catch (TypeException e) { System.debug('Messaging | ' + e.getMessage().substringBefore('@')); }
try { x = (System.Schema) o; System.debug('Schema | ok'); } catch (TypeException e) { System.debug('Schema | ' + e.getMessage().substringBefore('@')); }
try { x = (System.Search) o; System.debug('Search | ok'); } catch (TypeException e) { System.debug('Search | ' + e.getMessage().substringBefore('@')); }
try { x = (System.System) o; System.debug('System | ok'); } catch (TypeException e) { System.debug('System | ' + e.getMessage().substringBefore('@')); }
try { x = (System.WebServiceCallout) o; System.debug('WebServiceCallout | ok'); } catch (TypeException e) { System.debug('WebServiceCallout | ' + e.getMessage().substringBefore('@')); }
