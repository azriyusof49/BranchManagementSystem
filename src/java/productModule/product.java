package productModule;

public class product {
    String pName;
    int quantity;
    double price;
    int id;
    String orderid;

    public product(){

    }

    public int getQuantity() {
        return quantity;
    }
    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public String getpName() {
        return pName;
    }
    public void setpName(String pName) {
        this.pName = pName;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // public String getOrderid() {
    //     return orderid;
    // }

    // public void setOrderid(String orderid) {
    //     this.orderid = orderid;
    // }
}
