package productModule;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author Azuri
 */
import java.util.*;
import java.sql.*;

public class productData {
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bms", "root", "");
        } catch (Exception e) {
            System.out.println(e);
        }
        return con;
    }

    public static int save(product e) {
        int status = 0;
        try {
            Connection con = productData.getConnection();
            PreparedStatement ps = con
                    .prepareStatement("insert into product(productName,quantity,price) values (?,?,?)");

            ps.setString(1, e.getpName());
            ps.setInt(2, e.getQuantity());
            ps.setDouble(3, e.getPrice());


            status = ps.executeUpdate();
            con.close();

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return status;
    }

    public static int update(product e) {
        int status = 0;
        try {
            Connection con = productData.getConnection();
            PreparedStatement ps = con
                    .prepareStatement("update product set productName=?, quantity=?, price=? where productid=?");

            ps.setString(1, e.getpName());
            ps.setInt(2, e.getQuantity());
            ps.setDouble(3, e.getPrice());
            ps.setInt(4, e.getId());

            status = ps.executeUpdate();
            con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return status;
    }

    public static int delete(int id) {
        int status = 0;
        try {
            Connection con = productData.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM product WHERE productid = ?");

            ps.setInt(1, id);

            status = ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public static product getProductById(int id){
        product e = new product();
        
        try{
            Connection con = productData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from product where productid=?");
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setId(rs.getInt(1));
                e.setpName(rs.getString(2));
                e.setQuantity(rs.getInt(3));
                e.setPrice(rs.getDouble(4));
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }

    public static List<product> getAllProduct() {
        List<product> list = new ArrayList<>();

        // It’s better to spell out your column names (and match exactly your schema)
        String sql = "SELECT productid, productName, quantity, price FROM product";

        // Use try‑with‑resources so everything is closed automatically
        try (
                Connection con = productData.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();) {
            while (rs.next()) {
                product e = new product();
                e.setId(rs.getInt("productid"));
                e.setpName(rs.getString("productName"));
                e.setQuantity(rs.getInt("quantity"));
                e.setPrice(rs.getDouble("price")); // match your column name
                // e.setOrderid(rs.getString("orderid")); // match your column name

                list.add(e);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }

        return list;
    }
}
