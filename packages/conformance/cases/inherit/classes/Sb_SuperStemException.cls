public class Sb_SuperStemException extends Sb_SuperRootException {
    public String stemType() {
        return super.getTypeName();
    }

    public String stemText() {
        return super.toString();
    }
}
