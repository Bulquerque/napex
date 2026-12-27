// The runtime type of the Ids of the platform methods no other case asks: lead convert requests and the other enqueueJob overloads.
Database.LeadConvert convert = new Database.LeadConvert();
String text = '005000000000001';
convert.setContactId('003000000000001');
convert.setOpportunityId('006000000000001');
convert.setOwnerId(text);
System.debug('request ' + Sb_IdTypes.k(convert.getContactId()) + ' ' + Sb_IdTypes.k(convert.getOpportunityId()) + ' ' + Sb_IdTypes.k(convert.getOwnerId()));
AsyncOptions options = new AsyncOptions();
options.MaximumQueueableStackDepth = 2;
System.debug('enqueue options ' + Sb_IdTypes.k(System.enqueueJob(new Sb_IdJob(), options)));
System.debug('enqueue delay ' + Sb_IdTypes.k(System.enqueueJob(new Sb_IdJob(), 1)));
