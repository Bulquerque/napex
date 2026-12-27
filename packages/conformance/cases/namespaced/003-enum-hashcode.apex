// variant: namespaced
// System.hashCode of enum values made in a namespace, asked by a class of it.
maxm.Sb_NsHash.show();
enum Color { RED }
System.debug('enum of the script ' + System.hashCode(Color.RED));
