import java.util.Date;

public class KhachHang extends NguoiDung {
    private int id;
    private String role;
    private String barcode;
    public KhachHang(int id, String username, String password, String fullname, String email, String phone,
            String address, Date dob, int id2, String role, String barcode) {
        super(id, username, password, fullname, email, phone, address, dob);
        id = id2;
        this.role = role;
        this.barcode = barcode;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public String getRole() {
        return role;
    }
    public void setRole(String role) {
        this.role = role;
    }
    public String getBarcode() {
        return barcode;
    }
    public void setBarcode(String barcode) {
        this.barcode = barcode;
    }
    
}
