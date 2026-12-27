public class Sb_CursorLater implements Queueable {
    private Database.PaginationCursor paged;
    private Database.Cursor plain;

    public Sb_CursorLater(Database.PaginationCursor paged, Database.Cursor plain) {
        this.paged = paged;
        this.plain = plain;
    }

    public void execute(QueueableContext context) {
        List<String> out = new List<String>();
        Database.CursorFetchResult result = paged.fetchPage(0, 3);
        out.add('page: ' + show(result.getRecords()) + ' next ' + result.getNextIndex() + ' deleted ' + result.getNumDeletedRecords() + ' records ' + paged.getNumRecords());
        out.add('fetch: ' + show(plain.fetch(0, 3)) + ' records ' + plain.getNumRecords());
        insert new Contact(LastName = 'Sblater', Description = String.join(out, '\n'));
    }

    private static String show(List<SObject> rows) {
        List<String> found = new List<String>();
        for (SObject row : rows) {
            found.add(row.get('Name') + '/' + row.get('Site'));
        }
        return String.join(found, ', ');
    }
}
