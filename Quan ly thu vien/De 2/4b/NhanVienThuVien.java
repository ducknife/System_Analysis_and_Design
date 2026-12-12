public class NhanVienThuVien extends NguoiDung{
    private int id;
    private String role;
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public NhanVienThuVien(int id, String role) {
        this.id = id;
        this.role = role;
    }
    public NhanVienThuVien(int id, String username, String password, String address, String email, String fullname,
            String phone, String identityCard, int id2, String role) {
        super(id, username, password, address, email, fullname, phone, identityCard);
        id = id2;
        this.role = role;
    }
    public String getRole() {
        return role;
    }
    public void setRole(String role) {
        this.role = role;
    }
}
