public class NguoiDung {
    private int id; 
    private String username; 
    private String password;
    private String address; 
    private String email;
    private String fullname; 
    private String phone; 
    private String identityCard;
    public NguoiDung() {
    }
    public int getId() {
        return id;
    }
    public NguoiDung(int id, String username, String password, String address, String email, String fullname,
            String phone, String identityCard) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.address = address;
        this.email = email;
        this.fullname = fullname;
        this.phone = phone;
        this.identityCard = identityCard;
    }
    public void setId(int id) {
        this.id = id;
    }
    public String getUsername() {
        return username;
    }
    public void setUsername(String username) {
        this.username = username;
    }
    public String getPassword() {
        return password;
    }
    public void setPassword(String password) {
        this.password = password;
    }
    public String getAddress() {
        return address;
    }
    public void setAddress(String address) {
        this.address = address;
    }
    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }
    public String getFullname() {
        return fullname;
    }
    public void setFullname(String fullname) {
        this.fullname = fullname;
    }
    public String getPhone() {
        return phone;
    }
    public void setPhone(String phone) {
        this.phone = phone;
    }
    public String getIdentityCard() {
        return identityCard;
    }
    public void setIdentityCard(String identityCard) {
        this.identityCard = identityCard;
    } 
}