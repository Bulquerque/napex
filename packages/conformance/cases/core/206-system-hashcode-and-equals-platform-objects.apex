// System.hashCode and System.equals of platform objects: which are compared by content and which by reference, and a negative zero.
class OwnException extends Exception {
}
Exception math = new MathException();
System.debug('exception ' + (System.hashCode(math) == System.hashCode(math)) + ' ' + (System.hashCode(math) == System.hashCode(new MathException())) + ' ' + System.equals(math, math) + ' ' + System.equals(math, new MathException()));
OwnException own = new OwnException('a');
System.debug('own exception ' + (System.hashCode(own) == System.hashCode(own)) + ' ' + (System.hashCode(own) == System.hashCode(new OwnException('a'))) + ' ' + System.equals(own, new OwnException('a')));
SelectOption option = new SelectOption('a', 'b');
System.debug('option ' + (System.hashCode(option) == System.hashCode(option)) + ' ' + (System.hashCode(option) == System.hashCode(new SelectOption('a', 'b'))) + ' ' + System.equals(option, option) + ' ' + System.equals(option, new SelectOption('a', 'b')));
System.debug('version ' + System.hashCode(new Version(1, 2)) + ' ' + System.equals(new Version(1, 2), new Version(1, 2)));
Url link = new Url('https://example.com/a');
System.debug('url ' + (System.hashCode(link) == System.hashCode(link)) + ' ' + (System.hashCode(link) == System.hashCode(new Url('https://example.com/a'))) + ' ' + System.equals(link, new Url('https://example.com/a')));
UUID one = UUID.fromString('123e4567-e89b-42d3-a456-426614174000');
System.debug('uuid ' + System.hashCode(one) + ' ' + one.hashCode() + ' ' + System.equals(one, UUID.fromString('123e4567-e89b-42d3-a456-426614174000')));
Schema.DescribeSObjectResult described = Account.SObjectType.getDescribe();
System.debug('describe ' + (System.hashCode(described) == System.hashCode(described)) + ' ' + (System.hashCode(described) == System.hashCode(Account.SObjectType.getDescribe())) + ' ' + System.equals(described, Account.SObjectType.getDescribe()));
HttpRequest request = new HttpRequest();
System.debug('request ' + (System.hashCode(request) == System.hashCode(request)) + ' ' + (System.hashCode(request) == System.hashCode(new HttpRequest())) + ' ' + System.equals(request, request) + ' ' + System.equals(request, new HttpRequest()));
Double negative = Double.valueOf('-0.0');
Double zero = Double.valueOf('0.0');
System.debug('zero ' + System.hashCode(negative) + ' ' + System.hashCode(zero) + ' ' + System.equals(negative, zero) + ' ' + negative.equals(zero));
SelectOption disabled = new SelectOption('a', 'b', true);
System.debug('option parts ' + System.equals(option, new SelectOption('a', 'c')) + ' ' + System.equals(option, new SelectOption('c', 'b')) + ' ' + System.equals(option, disabled) + ' ' + System.equals(option, new SelectOption('A', 'B')));
SelectOption unescaped = new SelectOption('a', 'b');
unescaped.setEscapeItem(false);
System.debug('option escape ' + System.equals(option, unescaped) + ' ' + (System.hashCode(option) == System.hashCode(unescaped)));
System.debug('option hash ' + System.hashCode(option) + ' ' + System.hashCode(new SelectOption('a', 'c')) + ' ' + System.hashCode(new SelectOption('c', 'b')) + ' ' + System.hashCode(disabled));
System.debug('option held ' + (option == new SelectOption('a', 'b')) + ' ' + new Set<Object>{ option }.contains(new SelectOption('a', 'b')) + ' ' + new List<SelectOption>{ option }.contains(new SelectOption('a', 'b')));
System.debug('negative zero ' + System.equals(negative, 0.0) + ' ' + System.equals(0.0, negative) + ' ' + System.equals(negative, 0) + ' ' + (negative == zero));
