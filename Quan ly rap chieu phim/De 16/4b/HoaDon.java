import java.util.Date;

public class HoaDon {
    private int id;
    private Date createAt;
    private double totalPrice;
    private DonDatVe donDatVe;
    public HoaDon(int id, Date createAt, double totalPrice, DonDatVe donDatVe) {
        this.id = id;
        this.createAt = createAt;
        this.totalPrice = totalPrice;
        this.donDatVe = donDatVe;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public Date getCreateAt() {
        return createAt;
    }
    public void setCreateAt(Date createAt) {
        this.createAt = createAt;
    }
    public double getTotalPrice() {
        return totalPrice;
    }
    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }
    public DonDatVe getDonDatVe() {
        return donDatVe;
    }
    public void setDonDatVe(DonDatVe donDatVe) {
        this.donDatVe = donDatVe;
    }
    
}
