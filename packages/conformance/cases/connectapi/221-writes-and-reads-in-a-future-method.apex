// What a future method can do with a credential it has just created.
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
Sb_Run221Future.run('Sb_Run221c', 'create');
// next transaction after 90 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
System.debug('create');
seen('Sb_Run221c');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
Sb_Run221Future.run('Sb_Run221r', 'create, read');
// next transaction after 90 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
System.debug('create, read');
seen('Sb_Run221r');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
Sb_Run221Future.run('Sb_Run221u', 'create, update');
// next transaction after 90 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
System.debug('create, update');
seen('Sb_Run221u');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
Sb_Run221Future.run('Sb_Run221d', 'create, delete');
// next transaction after 90 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
System.debug('create, delete');
seen('Sb_Run221d');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
Sb_Run221Future.run('Sb_Run221x', 'create, catch');
// next transaction after 90 seconds
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
System.debug('create, catch');
seen('Sb_Run221x');
jobs();
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
void seen(String name) {
    for (ConnectApi.ExternalCredential c : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
        if (c.developerName == name) {
            System.debug(name + ' label=' + c.masterLabel);
        }
    }
}
void jobs() {
    for (AsyncApexJob job : [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_Run221Future' AND CreatedDate = TODAY ORDER BY CreatedDate DESC LIMIT 1]) {
        System.debug(job.Status + ' ' + job.ExtendedStatus);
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
dropExternal('clean Sb_Run221c', 'Sb_Run221c');
dropExternal('clean Sb_Run221r', 'Sb_Run221r');
dropExternal('clean Sb_Run221u', 'Sb_Run221u');
dropExternal('clean Sb_Run221d', 'Sb_Run221d');
dropExternal('clean Sb_Run221x', 'Sb_Run221x');
