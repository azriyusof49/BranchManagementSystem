package orderModule;


import java.util.ArrayList;
import java.util.List;
import java.sql.*;


public class orderData {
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

    public static int save(order e) {
        int status = 0;
        try {
            Connection con = orderData.getConnection();
            PreparedStatement ps = con
                    .prepareStatement("insert into listorder(productId,quantity,status,userId) values (?,?,?,?)");

            ps.setInt(1, e.getProductid());
            ps.setInt(2, e.getQuantity());
            ps.setString(3, e.getStatus());
            ps.setInt(4, e.getUserId());


            status = ps.executeUpdate();
            con.close();

        } catch (Exception ex) {
            ex.printStackTrace();
            ex.printStackTrace(System.out);

        }

        return status;
    }


    public static int update(order e) {
        int status = 0;
        try {
            Connection con = orderData.getConnection();
            PreparedStatement ps = con
                    .prepareStatement("update listorder set productId=?, quantity=?, status=?, adminId=? where orderId=?");

            ps.setInt(1, e.getProductid());
            ps.setInt(2, e.getQuantity());
            ps.setString(3, e.getStatus());
            ps.setInt(4, e.getAdminid());
            ps.setInt(5, e.getOrderid());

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
            Connection con = orderData.getConnection();

            // First delete from agent table
            PreparedStatement ls = con.prepareStatement("DELETE FROM listorder WHERE orderId = ?");
            ls.setInt(1, id);
            status = ls.executeUpdate();

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }


    public static order getOrderById(int id){
        order e = new order();
        
        try{
            Connection con = orderData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from listorder where orderId =?");
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setOrderid(rs.getInt(1));
                e.setUserId(rs.getInt(2));
                e.setOrderDate(rs.getDate(3));
                e.setProductid(rs.getInt(4));
                e.setQuantity(rs.getInt(5));
                e.setStatus(rs.getString(6));
                e.setAdminid(rs.getInt(7));
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }

    public static List<order> getAllOrder() {
        List<order> list = new ArrayList<>();

        // It’s better to spell out your column names (and match exactly your schema)
        String sql = "SELECT orderId, userId, orderDate, productId, quantity, status, adminId FROM listorder";

        // Use try‑with‑resources so everything is closed automatically
        try (
                Connection con = orderData.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();) {
            while (rs.next()) {
                order e = new order();
                e.setOrderid(rs.getInt("orderId"));
                e.setUserId(rs.getInt("userId"));
                e.setOrderDate(rs.getDate("orderDate"));
                e.setProductid(rs.getInt("productId"));
                e.setQuantity(rs.getInt("quantity"));
                e.setStatus(rs.getString("status"));
                e.setAdminid(rs.getInt("adminId"));

                list.add(e);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }

        return list;
    }
}
