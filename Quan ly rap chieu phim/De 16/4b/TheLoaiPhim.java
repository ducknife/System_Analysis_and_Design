public class TheLoaiPhim {
    private int id;
    private String name;
    private TheLoai theLoai;
    public TheLoaiPhim(int id, String name, TheLoai theLoai) {
        this.id = id;
        this.name = name;
        this.theLoai = theLoai;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }
    public TheLoai getTheLoai() {
        return theLoai;
    }
    public void setTheLoai(TheLoai theLoai) {
        this.theLoai = theLoai;
    }
    
}
