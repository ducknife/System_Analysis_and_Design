import java.util.Date;

public class PhieuTra {
    private int id;
    private Date returnDate;
    public PhieuTra(int id, Date returnDate) {
        this.id = id;
        this.returnDate = returnDate;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public Date getReturnDate() {
        return returnDate;
    }
    public void setReturnDate(Date returnDate) {
        this.returnDate = returnDate;
    }
    
}
