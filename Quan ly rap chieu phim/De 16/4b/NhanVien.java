import java.util.Date;

public class NhanVien extends NguoiDung {
    private int id;
    private String role;
    public NhanVien(int id, String username, String password, String fullname, String email, String phone,
            String address, Date dob, int id2, String role) {
        super(id, username, password, fullname, email, phone, address, dob);
        id = id2;
        this.role = role;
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
    
}
