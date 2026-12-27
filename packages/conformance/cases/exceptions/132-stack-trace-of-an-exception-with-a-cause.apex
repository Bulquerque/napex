// The stack trace of an exception that has a cause, given to the constructor or to initCause.
Exc_AppException first =
  new Exc_AppException('i');
Exc_AppException mid =
  new Exc_AppException('m', first);
Exc_AppException third =
  new Exc_AppException(mid);
System.debug(mid.getStackTraceString().replace('\n','|'));
System.debug(third.getStackTraceString().replace('\n','|'));
Exception raised;
try {
  Integer z = 1/0;
} catch (Exception e) { raised = e; }
System.debug(new Exc_AppException('w', raised).getStackTraceString().replace('\n','|'));
Exc_AppException viaNew = new Exc_AppException('a');
viaNew.initCause(raised);
System.debug(viaNew.getStackTraceString().replace('\n','|'));
try { throw third; } catch (Exception e) { System.debug(e.getStackTraceString().replace('\n','|')); }
