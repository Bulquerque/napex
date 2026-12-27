// Creating and updating credentials from a Queueable, a future method, a batch and a trigger, and from a job a trigger enqueues.
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
System.enqueueJob(new Sb_Run218Queue('Sb_Run218q', false));
// next transaction after 30 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
seen('Sb_Run218q');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
Sb_Run218Future.write('Sb_Run218f');
// next transaction after 30 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
seen('Sb_Run218f');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
Database.executeBatch(new Sb_Run218Batch('Sb_Run218b'));
// next transaction after 30 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
seen('Sb_Run218b');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
try {
    insert new Account(Name = 'Sb_Run218 write');
    System.debug('trigger wrote');
} catch (Exception e) {
    fail('trigger', e);
}
// next transaction after 30 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
seen('Sb_Run218t');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
insert new Account(Name = 'Sb_Run218 enqueue');
// next transaction after 30 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
seen('Sb_Run218e');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
System.enqueueJob(new Sb_Run218Queue('Sb_Run218q', true));
// next transaction after 30 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
seen('Sb_Run218q');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Run218%'];
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void jobs() {
    for (AsyncApexJob job : [SELECT ApexClass.Name, JobType, Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name LIKE 'Sb_Run218%' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.ApexClass.Name + ' ' + job.JobType + ' ' + job.Status + ' errors=' + job.NumberOfErrors + ' ' + job.ExtendedStatus);
    }
}
void seen(String name) {
    System.debug(name + ' named=' + [SELECT MasterLabel FROM NamedCredential WHERE DeveloperName = :name].size());
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
dropNamed('clean Sb_Run218q', 'Sb_Run218q');
dropNamed('clean Sb_Run218f', 'Sb_Run218f');
dropNamed('clean Sb_Run218b', 'Sb_Run218b');
dropNamed('clean Sb_Run218t', 'Sb_Run218t');
dropNamed('clean Sb_Run218e', 'Sb_Run218e');
dropExternal('clean Sb_Run218q', 'Sb_Run218q');
dropExternal('clean Sb_Run218f', 'Sb_Run218f');
dropExternal('clean Sb_Run218b', 'Sb_Run218b');
dropExternal('clean Sb_Run218t', 'Sb_Run218t');
dropExternal('clean Sb_Run218e', 'Sb_Run218e');
