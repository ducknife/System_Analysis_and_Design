import java.util.Date;
import java.util.List;

public class Phim {
    private int id;
    private String name;
    private String description;
    private int duration;
    private Date releaseDate;
    private String country;
    private List<DaoDienPhim> daoDienPhims;
    private List<DienVienPhim> dienVienPhims;
    private List<TheLoaiPhim> theLoaiPhims;
    public Phim(int id, String name, String description, int duration, Date releaseDate, String country,
            List<DaoDienPhim> daoDienPhims, List<DienVienPhim> dienVienPhims, List<TheLoaiPhim> theLoaiPhims) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.duration = duration;
        this.releaseDate = releaseDate;
        this.country = country;
        this.daoDienPhims = daoDienPhims;
        this.dienVienPhims = dienVienPhims;
        this.theLoaiPhims = theLoaiPhims;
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
    public String getDescription() {
        return description;
    }
    public void setDescription(String description) {
        this.description = description;
    }
    public int getDuration() {
        return duration;
    }
    public void setDuration(int duration) {
        this.duration = duration;
    }
    public Date getReleaseDate() {
        return releaseDate;
    }
    public void setReleaseDate(Date releaseDate) {
        this.releaseDate = releaseDate;
    }
    public String getCountry() {
        return country;
    }
    public void setCountry(String country) {
        this.country = country;
    }
    public List<DaoDienPhim> getDaoDienPhims() {
        return daoDienPhims;
    }
    public void setDaoDienPhims(List<DaoDienPhim> daoDienPhims) {
        this.daoDienPhims = daoDienPhims;
    }
    public List<DienVienPhim> getDienVienPhims() {
        return dienVienPhims;
    }
    public void setDienVienPhims(List<DienVienPhim> dienVienPhims) {
        this.dienVienPhims = dienVienPhims;
    }
    public List<TheLoaiPhim> getTheLoaiPhims() {
        return theLoaiPhims;
    }
    public void setTheLoaiPhims(List<TheLoaiPhim> theLoaiPhims) {
        this.theLoaiPhims = theLoaiPhims;
    }
    
}
