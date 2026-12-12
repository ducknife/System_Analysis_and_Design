import java.util.Date;
import java.util.List;

public class DonDatVe {
    private int id;
    private Date createAt;
    private String paymentMethod;
    private String note;
    private List<Ve> ves;
    private NhanVien nhanVien;
    private KhachHang khachHang;
    public DonDatVe(int id, Date createAt, String paymentMethod, String note, List<Ve> ves, NhanVien nhanVien,
            KhachHang khachHang) {
        this.id = id;
        this.createAt = createAt;
        this.paymentMethod = paymentMethod;
        this.note = note;
        this.ves = ves;
        this.nhanVien = nhanVien;
        this.khachHang = khachHang;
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
    public String getPaymentMethod() {
        return paymentMethod;
    }
    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }
    public String getNote() {
        return note;
    }
    public void setNote(String note) {
        this.note = note;
    }
    public List<Ve> getVes() {
        return ves;
    }
    public void setVes(List<Ve> ves) {
        this.ves = ves;
    }
    public NhanVien getNhanVien() {
        return nhanVien;
    }
    public void setNhanVien(NhanVien nhanVien) {
        this.nhanVien = nhanVien;
    }
    public KhachHang getKhachHang() {
        return khachHang;
    }
    public void setKhachHang(KhachHang khachHang) {
        this.khachHang = khachHang;
    }
    
}
