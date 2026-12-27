public class Json_OldVersion {
  public static String describe() {
    return JSON.serialize(Pricebook2.SObjectType.getDescribe());
  }
}
