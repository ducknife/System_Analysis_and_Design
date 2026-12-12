public class KhoanTheChap {
    private int id;
    private String name;
    private String moneyUnit;
    public KhoanTheChap(int id, String name, String moneyUnit) {
        this.id = id;
        this.name = name;
        this.moneyUnit = moneyUnit;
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
    public String getMoneyUnit() {
        return moneyUnit;
    }
    public void setMoneyUnit(String moneyUnit) {
        this.moneyUnit = moneyUnit;
    }
    
}
