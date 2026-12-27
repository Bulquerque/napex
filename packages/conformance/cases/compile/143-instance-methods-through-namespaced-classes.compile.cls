// An instance method of a class in a namespace called through the class's name.
public class Sb_NsRequestBody {
    void run() {
        HttpRequest.getBody();
    }
}
// next class
public class Sb_NsRequestSetBody {
    void run() {
        HttpRequest.setBody('a');
    }
}
// next class
public class Sb_NsRequestQualified {
    void run() {
        System.HttpRequest.getBody();
    }
}
// next class
public class Sb_NsHttpSend {
    void run() {
        Http.send(new HttpRequest());
    }
}
// next class
public class Sb_NsPatternPattern {
    void run() {
        Pattern.pattern();
    }
}
// next class
public class Sb_NsTypeName {
    void run() {
        Type.getName();
    }
}
// next class
public class Sb_NsVersionMajor {
    void run() {
        Version.major();
    }
}
// next class
public class Sb_NsSaveResultSuccess {
    void run() {
        Database.SaveResult.isSuccess();
    }
}
// next class
public class Sb_NsSaveResultErrors {
    void run() {
        Database.SaveResult.getErrors();
    }
}
// next class
public class Sb_NsErrorMessage {
    void run() {
        Database.Error.getMessage();
    }
}
// next class
public class Sb_NsDescribeName {
    void run() {
        Schema.DescribeSObjectResult.getName();
    }
}
// next class
public class Sb_NsDescribeBare {
    void run() {
        DescribeSObjectResult.getName();
    }
}
// next class
public class Sb_NsSObjectTypeDescribe {
    void run() {
        Schema.SObjectType.getDescribe();
    }
}
// next class
public class Sb_NsFieldDescribe {
    void run() {
        Schema.SObjectField.getDescribe();
    }
}
// next class
public class Sb_NsControllerId {
    void run() {
        ApexPages.StandardController.getId();
    }
}
// next class
public class Sb_NsEmailSubject {
    void run() {
        Messaging.SingleEmailMessage.setSubject('a');
    }
}
// next class
public class Sb_NsParserNext {
    void run() {
        JSONParser.nextToken();
    }
}
// next class
public class Sb_NsGeneratorString {
    void run() {
        JSONGenerator.getAsString();
    }
}
// next class
public class Sb_NsUrlHost {
    void run() {
        Url.getHost();
    }
}
// next class
public class Sb_NsLocationLatitude {
    void run() {
        Location.getLatitude();
    }
}
// next class
public class Sb_NsMatcherFind {
    void run() {
        Matcher.find();
    }
}
// next class
public class Sb_NsPageUrl {
    void run() {
        PageReference.getUrl();
    }
}
// next class
public class Sb_NsXmlName {
    void run() {
        Dom.XmlNode.getName();
    }
}
// next class
public class Sb_NsSetSelected {
    void run() {
        ApexPages.StandardSetController.setSelected(new List<Account>());
    }
}
// next class
public class Sb_NsSetTo {
    void run() {
        Messaging.SingleEmailMessage.setToAddresses(new List<String>());
    }
}
// next class
public class Sb_NsSetTarget {
    void run() {
        Messaging.SingleEmailMessage.setTargetObjectId('001000000000000');
    }
}
// next class
public class Sb_NsFieldType {
    void run() {
        Schema.DescribeFieldResult.getType();
    }
}
// next class
public class Sb_NsFieldPicklist {
    void run() {
        Schema.DescribeFieldResult.getPicklistValues();
    }
}
// next class
public class Sb_NsFieldsMap {
    void run() {
        Schema.SObjectTypeFields.getMap();
    }
}
// next class
public class Sb_NsChildren {
    void run() {
        Schema.DescribeSObjectResult.getChildRelationships();
    }
}
// next class
public class Sb_NsBodyBlob {
    void run() {
        HttpRequest.setBodyAsBlob(null);
    }
}
// next class
public class Sb_NsBodyNull {
    void run() {
        HttpRequest.setBody(null);
    }
}
// next class
public class Sb_NsParserRead {
    void run() {
        JSONParser.readValueAs(String.class);
    }
}
