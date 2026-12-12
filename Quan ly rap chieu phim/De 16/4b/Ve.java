public class Ve {
    private int id;
    private double price;
    private String ticketType;
    private Ghe ghe;
    private SuatChieu suatChieu;
    public Ve(int id, double price, String ticketType, Ghe ghe, SuatChieu suatChieu) {
        this.id = id;
        this.price = price;
        this.ticketType = ticketType;
        this.ghe = ghe;
        this.suatChieu = suatChieu;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public double getPrice() {
        return price;
    }
    public void setPrice(double price) {
        this.price = price;
    }
    public String getTicketType() {
        return ticketType;
    }
    public void setTicketType(String ticketType) {
        this.ticketType = ticketType;
    }
    public Ghe getGhe() {
        return ghe;
    }
    public void setGhe(Ghe ghe) {
        this.ghe = ghe;
    }
    public SuatChieu getSuatChieu() {
        return suatChieu;
    }
    public void setSuatChieu(SuatChieu suatChieu) {
        this.suatChieu = suatChieu;
    }
    
}
