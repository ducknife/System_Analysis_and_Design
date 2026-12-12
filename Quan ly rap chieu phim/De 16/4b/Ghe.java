public class Ghe {
    private int id;
    private String seatType;
    private String status;
    public Ghe(int id, String seatType, String status) {
        this.id = id;
        this.seatType = seatType;
        this.status = status;
    }

    public int getId(){
        return id;
    }

    public String getSeatType() {
        return seatType;
    }

    public String getStatus() {
        return status;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setSeatType(String seatType) {
        this.seatType = seatType;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
