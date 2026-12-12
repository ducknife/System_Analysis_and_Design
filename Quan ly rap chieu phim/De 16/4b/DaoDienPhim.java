public class DaoDienPhim {
    private int id;
    private String name;
    private String note;
    private DaoDien daoDien;
    public DaoDienPhim (int id, String name, String note, DaoDien daoDien) {
        this.id = id;
        this.name = name;
        this.note = note;
        this.daoDien = daoDien;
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
    public void setDaoDien(DaoDien daoDien) {
        this.daoDien = daoDien;
    }
    public DaoDien getDaoDien() {
        return daoDien;
    }
    
}
