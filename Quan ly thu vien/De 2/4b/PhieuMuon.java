import java.util.Date;
import java.util.List;

public class PhieuMuon {
    private int id; 
    private Date borrowDate;
    private BanDoc banDoc;
    private NhanVienThuVien nhanVienThuVien;
    private List<ChiTietTheChap> chiTietTheChaps;
    private List<TaiLieuMuon> taiLieuMuons;
    private List<ChiTietLoiHong> chiTietLoiHongs;
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public Date getBorrowDate() {
        return borrowDate;
    }
    public void setBorrowDate(Date borrowDate) {
        this.borrowDate = borrowDate;
    }
    public BanDoc getBanDoc() {
        return banDoc;
    }
    public void setBanDoc(BanDoc banDoc) {
        this.banDoc = banDoc;
    }
    public NhanVienThuVien getNhanVienThuVien() {
        return nhanVienThuVien;
    }
    public void setNhanVienThuVien(NhanVienThuVien nhanVienThuVien) {
        this.nhanVienThuVien = nhanVienThuVien;
    }

    
}
