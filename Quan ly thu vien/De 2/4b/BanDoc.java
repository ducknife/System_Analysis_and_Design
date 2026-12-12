public class BanDoc extends NguoiDung{
    private int id;
    private String barcode; 
    private String role;
    public BanDoc(String barcode, String role) {
        this.barcode = barcode;
        this.role = role;
    }
    public BanDoc(int id, String username, String password, String address, String email, String fullname, String phone,
            String identityCard, String barcode, String role) {
        super(id, username, password, address, email, fullname, phone, identityCard);
        this.barcode = barcode;
        this.role = role;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public String getBarcode() {
        return barcode;
    }
    public void setBarcode(String barcode) {
        this.barcode = barcode;
    }
    public String getRole() {
        return role;
    }
    public void setRole(String role) {
        this.role = role;
    }
    
}
