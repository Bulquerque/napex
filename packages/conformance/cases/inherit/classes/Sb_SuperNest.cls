public class Sb_SuperNest {
    public virtual class BaseException extends Exception {
    }

    public class LeafException extends BaseException {
        public String type() {
            return super.getTypeName();
        }
    }
}
