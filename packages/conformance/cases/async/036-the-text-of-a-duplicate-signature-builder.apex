// The text of the builder of a duplicate signature.
System.debug(QueueableDuplicateSignature.Builder());
System.debug(QueueableDuplicateSignature.Builder().toString());
System.debug(String.valueOf(QueueableDuplicateSignature.Builder().addString('it\'s, é').addInteger(-5)));
Id user = UserInfo.getUserId();
System.debug(String.valueOf(QueueableDuplicateSignature.Builder().addId(user)).replace(user, '<18>').replace(String.valueOf(user).left(15), '<15>'));
System.debug('' + QueueableDuplicateSignature.Builder().addString('a').addString('b'));
