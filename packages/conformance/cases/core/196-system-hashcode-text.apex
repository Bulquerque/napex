// System.hashCode of Strings, Ids, Blobs and Types: a String differs by case, an Id of 15 characters hashes as its 18.
System.debug(System.hashCode('abc'));
System.debug(System.hashCode('ABC'));
System.debug(System.hashCode(''));
System.debug(System.hashCode('æøå €'));
System.debug('abc'.hashCode());
System.debug(System.hashCode(Id.valueOf('001000000000001')));
System.debug(System.hashCode(Id.valueOf('001000000000001AAA')));
System.debug(System.hashCode('001000000000001'));
System.debug(System.hashCode('001000000000001AAA'));
System.debug(System.hashCode(Blob.valueOf('a')));
System.debug(System.hashCode(Blob.valueOf('')));
System.debug(System.hashCode(Blob.valueOf('ab')));
System.debug(System.hashCode(EncodingUtil.convertFromHex('ff80')));
class Plain {
}
System.debug(System.hashCode(Account.class));
System.debug(System.hashCode(Integer.class));
System.debug(System.hashCode(String.class));
System.debug(System.hashCode(Plain.class));
System.debug(System.hashCode(Type.forName('account')));
System.debug(System.hashCode(Type.forName('Account')));
System.debug(Type.forName('account').equals(Account.class));
System.debug(Plain.class.hashCode());
System.debug(System.hashCode(List<String>.class));
System.debug(System.hashCode(Map<Id, List<Account>>.class));
System.debug(System.hashCode(Sb_HashShapes.Size.class));
System.debug(System.hashCode(Sb_HashShapes.class));
System.debug(System.hashCode(Type.forName('sb_hashshapes')));
