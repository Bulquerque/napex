public virtual class Sb_SuperRootException extends Exception {
    public String rootType() {
        return super.getTypeName();
    }

    public String rootText() {
        return super.toString();
    }
}
