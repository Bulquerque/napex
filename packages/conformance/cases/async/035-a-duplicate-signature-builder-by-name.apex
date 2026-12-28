// Type.forName on the builder of a duplicate signature, and the text of a builder.
System.debug(Type.forName('QueueableDuplicateSignature.Builder'));
System.debug(Type.forName('System.QueueableDuplicateSignature.Builder'));
System.debug(Type.forName('System', 'QueueableDuplicateSignature.Builder'));
System.debug(Type.forName('', 'QueueableDuplicateSignature.Builder'));
System.debug(QueueableDuplicateSignature.Builder().addString('a').addInteger(1));
