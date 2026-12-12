public class LoiHong {
    private int id;
    public LoiHong(int id, String name, double fine) {
        this.id = id;
        this.name = name;
        this.fine = fine;
    }
    private String name;
    private double fine;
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
    public double getFine() {
        return fine;
    }
    public void setFine(double fine) {
        this.fine = fine;
    }
    
}
