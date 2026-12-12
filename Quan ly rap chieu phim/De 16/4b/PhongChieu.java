import java.util.List;

public class PhongChieu {
    private int id;
    private String name;
    private int totalSeat;
    private List<Ghe> ghes;
    public PhongChieu(int id, String name, int totalSeat, List<Ghe> ghes) {
        this.id = id;
        this.name = name;
        this.totalSeat = totalSeat;
        this.ghes = ghes;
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
    public int getTotalSeat() {
        return totalSeat;
    }
    public void setTotalSeat(int totalSeat) {
        this.totalSeat = totalSeat;
    }
    public List<Ghe> getGhes() {
        return ghes;
    }
    public void setGhes(List<Ghe> ghes) {
        this.ghes = ghes;
    }

    
}
