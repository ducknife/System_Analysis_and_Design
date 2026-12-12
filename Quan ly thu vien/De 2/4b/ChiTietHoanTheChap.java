public class ChiTietHoanTheChap extends ChiTietTheChap {
    private int id;
    private String note;
    public ChiTietHoanTheChap(int id, String moneyUnit, double value, int isReturned, KhoanTheChap khoanTheChap,
            int id2, String note) {
        super(id, moneyUnit, value, isReturned, khoanTheChap);
        id = id2;
        this.note = note;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public String getNote() {
        return note;
    }
    public void setNote(String note) {
        this.note = note;
    }
    
}
