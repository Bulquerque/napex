// The text of a duplicate signature.
Id user = UserInfo.getUserId();
System.QueueableDuplicateSignature.Builder b = QueueableDuplicateSignature.Builder().addString('a').addString('b');
System.QueueableDuplicateSignature shown = b.build();
System.debug(shown);
b.addInteger(-5).addInteger(0);
System.debug(shown);
System.debug(String.valueOf(QueueableDuplicateSignature.Builder().addId(user).build()).replace(user, '<18>').replace(String.valueOf(user).left(15), '<15>'));
System.debug(QueueableDuplicateSignature.Builder().addString('it\'s_1\\2').build().toString());
System.debug(QueueableDuplicateSignature.Builder().addString(' two  words ').addString('é').build().toString());
System.debug('' + new List<System.QueueableDuplicateSignature>{ shown });
