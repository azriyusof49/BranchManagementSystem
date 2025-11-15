/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package paymentModule;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author Azuri
 */
public class paymentData {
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

    public static int save(payment e) {
        int status = 0;
        try {
            Connection con = paymentData.getConnection();
            PreparedStatement ps = con
                    .prepareStatement("insert into payment(amount,orderId,userId) values (?,?,?)");

            ps.setDouble(1, e.getAmount());
            ps.setInt(2, e.getOrderId());
            ps.setInt(3, e.getUserId());


            status = ps.executeUpdate();
            con.close();

        } catch (Exception ex) {
            ex.printStackTrace();
            ex.printStackTrace(System.out);

        }

        return status;
    }


    public static int update(payment e) {
        int status = 0;
        try {
            Connection con = paymentData.getConnection();
            PreparedStatement ps = con
                    .prepareStatement("update listorder set amount=?, orderId=?, userId=? where paymentId=?");

            ps.setDouble(1, e.getAmount());
            ps.setInt(2, e.getOrderId());
            ps.setInt(3, e.getUserId());
            ps.setInt(4, e.getPaymentId());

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
            Connection con = paymentData.getConnection();

            // First delete from agent table
            PreparedStatement ls = con.prepareStatement("DELETE FROM payment WHERE paymentId = ?");
            ls.setInt(1, id);
            status = ls.executeUpdate();

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }


    public static payment getPaymentById(int id){
        payment e = new payment();
        
        try{
            Connection con = paymentData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from payment where paymentId =?");
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setPaymentId(rs.getInt(1));
                e.setAmount(rs.getInt(2));
                e.setPaymentDate(rs.getTimestamp(3));
                e.setOrderId(rs.getInt(4));
                e.setUserId(rs.getInt(5));
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }

    public static List<payment> getAllPayment() {
        List<payment> list = new ArrayList<>();

        // It’s better to spell out your column names (and match exactly your schema)
        String sql = "SELECT paymentId, amount, paymentDate, orderId, userId FROM payment";

        // Use try‑with‑resources so everything is closed automatically
        try (
                Connection con = paymentData.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();) {
            while (rs.next()) {
                payment e = new payment();
                e.setPaymentId(rs.getInt("paymentId"));
                e.setAmount(rs.getInt("amount"));
                e.setPaymentDate(rs.getTimestamp("paymentDate"));
                e.setOrderId(rs.getInt("orderId"));
                e.setUserId(rs.getInt("userId"));

                list.add(e);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }

        return list;
    }
}
