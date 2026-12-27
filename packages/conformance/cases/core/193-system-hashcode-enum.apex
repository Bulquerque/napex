// System.hashCode of an enum value: the same in every org, made from the type's full name and the value's ordinal.
enum Color { RED, GREEN }
enum Colour { RED, GREEN }
Object held = Color.GREEN;
System.debug(System.hashCode(Color.RED));
System.debug(System.hashCode(Color.GREEN));
System.debug(System.hashCode(held));
System.debug(System.hashCode(Colour.RED));
System.debug(Color.RED.hashCode());
System.debug(System.hashCode(Color.valueOf('RED')));
System.debug(System.hashCode(LoggingLevel.NONE));
System.debug(System.hashCode(LoggingLevel.ERROR));
System.debug(System.hashCode(System.RoundingMode.UP));
System.debug(System.hashCode(TriggerOperation.BEFORE_INSERT));
System.debug(System.hashCode(Schema.DisplayType.ADDRESS));
System.debug(LoggingLevel.ERROR.hashCode());
System.debug(System.hashCode(new List<Color>{ Color.RED }));
System.debug(System.hashCode(new Map<Color, Integer>{ Color.RED => 1 }));
System.debug(System.hashCode(Sb_HashColor.RED));
System.debug(System.hashCode(Sb_HashShapes.Size.LARGE));
System.debug(System.hashCode(ConnectApi.CredentialPrincipalType.values()[0]));
System.debug(System.hashCode(ConnectApi.CredentialPrincipalType.values()[1]));
