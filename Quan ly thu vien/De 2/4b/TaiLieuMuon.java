import java.util.Date;

public class TaiLieuMuon {
    private int id;
    private Date dueDate;
    private Date borrowDate;
    private Date returnDate;
    private double coverPrice;
    private TaiLieu taiLieu;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public TaiLieuMuon(int id, Date dueDate, Date borrowDate, Date returnDate, double coverPrice, TaiLieu taiLieu) {
        this.id = id;
        this.dueDate = dueDate;
        this.borrowDate = borrowDate;
        this.returnDate = returnDate;
        this.coverPrice = coverPrice;
        this.taiLieu = taiLieu;
    }

    public Date getDueDate() {
        return dueDate;
    }

    public void setDueDate(Date dueDate) {
        this.dueDate = dueDate;
    }

    public Date getBorrowDate() {
        return borrowDate;
    }

    public void setBorrowDate(Date borrowDate) {
        this.borrowDate = borrowDate;
    }

    public Date getReturnDate() {
        return returnDate;
    }

    public void setReturnDate(Date returnDate) {
        this.returnDate = returnDate;
    }

    public double getCoverPrice() {
        return coverPrice;
    }

    public void setCoverPrice(double coverPrice) {
        this.coverPrice = coverPrice;
    }

    public TaiLieu getTaiLieu() {
        return taiLieu;
    }

    public void setTaiLieu(TaiLieu taiLieu) {
        this.taiLieu = taiLieu;
    }
}
