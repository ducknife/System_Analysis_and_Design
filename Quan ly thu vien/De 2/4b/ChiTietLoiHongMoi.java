public class ChiTietLoiHongMoi {
    private int id;
    private double fine;
    private int quantity;
    private LoiHong loiHong;
    public ChiTietLoiHongMoi(int id, double fine, int quantity, LoiHong loiHong) {
        this.id = id;
        this.fine = fine;
        this.quantity = quantity;
        this.loiHong = loiHong;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public double getFine() {
        return fine;
    }
    public void setFine(double fine) {
        this.fine = fine;
    }
    public int getQuantity() {
        return quantity;
    }
    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
    public LoiHong getLoiHong() {
        return loiHong;
    }
    public void setLoiHong(LoiHong loiHong) {
        this.loiHong = loiHong;
    }
    
}
