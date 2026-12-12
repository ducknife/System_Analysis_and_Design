public class DienVienPhim {
    private int id;
    private String name;
    private String note;
    private DienVien dienVien;
    
    public DienVienPhim(int id, String name, String note, DienVien dienVien) {
        this.id = id;
        this.name = name;
        this.note = note;
        this.dienVien = dienVien;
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
    public String getNote() {
        return note;
    }
    public void setNote(String note) {
        this.note = note;
    }
    public DienVien getDienVien() {
        return dienVien;
    }
    public void setDienVien(DienVien dienVien) {
        this.dienVien = dienVien;
    }
    
}
