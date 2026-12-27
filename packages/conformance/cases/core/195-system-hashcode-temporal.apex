// System.hashCode of dates, times and Datetimes.
System.debug(System.hashCode(Date.newInstance(2024, 1, 2)));
System.debug(System.hashCode(Date.newInstance(1970, 1, 1)));
System.debug(System.hashCode(Date.newInstance(1900, 2, 28)));
System.debug(System.hashCode(Datetime.newInstanceGmt(2024, 1, 2, 3, 4, 5)));
System.debug(System.hashCode(Datetime.newInstance(1704164645123L)));
System.debug(System.hashCode(Datetime.newInstanceGmt(1960, 1, 2, 3, 4, 5)));
System.debug(System.hashCode(Time.newInstance(1, 2, 3, 4)));
System.debug(System.hashCode(Time.newInstance(0, 0, 0, 0)));
System.debug(System.hashCode(new List<Date>{ Date.newInstance(2024, 1, 2) }));
