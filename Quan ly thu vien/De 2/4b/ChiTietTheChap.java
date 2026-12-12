public class ChiTietTheChap {
    private int id;
    private String moneyUnit;
    private double value;
    private int isReturned;
    private KhoanTheChap khoanTheChap;
    public ChiTietTheChap(int id, String moneyUnit, double value, int isReturned, KhoanTheChap khoanTheChap) {
        this.id = id;
        this.moneyUnit = moneyUnit;
        this.value = value;
        this.isReturned = isReturned;
        this.khoanTheChap = khoanTheChap;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public String getMoneyUnit() {
        return moneyUnit;
    }
    public void setMoneyUnit(String moneyUnit) {
        this.moneyUnit = moneyUnit;
    }
    public double getValue() {
        return value;
    }
    public void setValue(double value) {
        this.value = value;
    }
    public int getIsReturned() {
        return isReturned;
    }
    public void setIsReturned(int isReturned) {
        this.isReturned = isReturned;
    }
    public KhoanTheChap getKhoanTheChap() {
        return khoanTheChap;
    }
    public void setKhoanTheChap(KhoanTheChap khoanTheChap) {
        this.khoanTheChap = khoanTheChap;
    }
}
