public class Sb_SuperTextException extends Exception {
    public override String toString() {
        return 'own';
    }

    public String text() {
        return super.toString();
    }
}
