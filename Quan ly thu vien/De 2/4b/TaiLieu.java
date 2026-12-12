public class TaiLieu {
    private int id;
    private String name;
    private String author;
    private String year;
    private double coverPrice;
    private String barcode;
    private String description;
    public TaiLieu(int id, String name, String author, String year, double coverPrice, String barcode,
            String description) {
        this.id = id;
        this.name = name;
        this.author = author;
        this.year = year;
        this.coverPrice = coverPrice;
        this.barcode = barcode;
        this.description = description;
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
    public String getAuthor() {
        return author;
    }
    public void setAuthor(String author) {
        this.author = author;
    }
    public String getYear() {
        return year;
    }
    public void setYear(String year) {
        this.year = year;
    }
    public double getCoverPrice() {
        return coverPrice;
    }
    public void setCoverPrice(double coverPrice) {
        this.coverPrice = coverPrice;
    }
    public String getBarcode() {
        return barcode;
    }
    public void setBarcode(String barcode) {
        this.barcode = barcode;
    }
    public String getDescription() {
        return description;
    }
    public void setDescription(String description) {
        this.description = description;
    }
    
}
