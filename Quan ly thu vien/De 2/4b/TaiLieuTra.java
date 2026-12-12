import java.util.Date;

public class TaiLieuTra extends TaiLieuMuon {
    private int id;
    private double fineReturnLate;
    
    public TaiLieuTra(int id, Date dueDate, Date borrowDate, Date returnDate, double coverPrice, TaiLieu taiLieu,
            int id2, double fineReturnLate) {
        super(id, dueDate, borrowDate, returnDate, coverPrice, taiLieu);
        id = id2;
        this.fineReturnLate = fineReturnLate;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public double getFineReturnLate() {
        return fineReturnLate;
    }
    public void setFineReturnLate(double fineReturnLate) {
        this.fineReturnLate = fineReturnLate;
    }
}
