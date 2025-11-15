/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package branchModule;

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
public class branchData {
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

    public static int saveAgentBranch(agent e) {
        int status = 0;
        try {
            Connection con = branchData.getConnection();
            PreparedStatement ps = con
                    .prepareStatement("insert into agent(branchId,managerId,userId) values (?,?,?)");

            ps.setInt(1, e.getBranchID());
            ps.setInt(2, e.getManagerID());
            ps.setInt(3, e.getUserID());


            status = ps.executeUpdate();
            con.close();

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return status;
    }

    public static int save(branch e) {
        int status = 0;
        try {
            Connection con = branchData.getConnection();
            PreparedStatement ps = con
                    .prepareStatement("insert into branch(managerId,branchName,branchLocation) values (?,?,?)");

            ps.setInt(1, e.getManagerId());
            ps.setString(2, e.getBranchName());
            ps.setString(3, e.getBranchLocation());


            status = ps.executeUpdate();
            con.close();

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return status;
    }

    public static int updateManagerId(int oldManagerId, int newManagerId) {
    int status = 0;
    Connection con = null;
    PreparedStatement ps = null;

    try {
        con = branchData.getConnection();
        ps = con.prepareStatement("UPDATE agent SET managerId = ? WHERE managerId = ?");

        ps.setInt(1, newManagerId);
        ps.setInt(2, oldManagerId);

        status = ps.executeUpdate();
    } catch (Exception ex) {
        ex.printStackTrace();
    } finally {
        // Always close resources in a finally block
        try {
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    return status;
}


    public static int update(branch e) {
        int status = 0;
        try {
            Connection con = branchData.getConnection();
            PreparedStatement ps = con
                    .prepareStatement("update branch set managerId=?, branchName=?, branchLocation=? where branchId=?");

            ps.setInt(1, e.getManagerId());
            ps.setString(2, e.getBranchName());
            ps.setString(3, e.getBranchLocation());
            ps.setInt(4, e.getBranchId());

            status = ps.executeUpdate();
            con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return status;
    }

    public static int deleteAgent(int id) {
        int status = 0;
        try {
            Connection con = branchData.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM agent WHERE agentId = ?");

            ps.setInt(1, id);

            status = ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public static int delete(int id) {
    int status = 0;
    try {
        Connection con = branchData.getConnection();

        // First delete from agent table
        PreparedStatement ls = con.prepareStatement("DELETE FROM agent WHERE branchId = ?");
        ls.setInt(1, id);
        ls.executeUpdate(); // Use executeUpdate() for DELETE

        // Then delete from branch table
        PreparedStatement ps = con.prepareStatement("DELETE FROM branch WHERE branchId = ?");
        ps.setInt(1, id);
        status = ps.executeUpdate();

        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
    return status;
}

    public static agent getAgentByUserId(int id){
        agent e = new agent();

        try{
            Connection con = branchData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from agent where userId =?");
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setAgentID(rs.getInt(1));
                e.setBranchID(rs.getInt(2));
                e.setManagerID(rs.getInt(3));
                e.setUserID(rs.getInt(4));
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }


    public static branch getBranchById(int id){
        branch e = new branch();
        
        try{
            Connection con = branchData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from branch where branchId =?");
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setBranchId(rs.getInt(1));
                e.setManagerId(rs.getInt(2));
                e.setBranchName(rs.getString(3));
                e.setBranchLocation(rs.getString(4));
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }

    public static branch getBranchByManagerId(int id){
        branch e = new branch();
        
        try{
            Connection con = branchData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from branch where managerId =?");
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setBranchId(rs.getInt(1));
                e.setManagerId(rs.getInt(2));
                e.setBranchName(rs.getString(3));
                e.setBranchLocation(rs.getString(4));
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }

    public static branch getUserIdByManagerId(int id){
        branch e = new branch();
        
        try{
            Connection con = branchData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from managers where managerId =?");

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setUserId(rs.getInt("userId"));
                e.setManagerId(rs.getInt("managerId"));
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }

    public static branch getManagerIdByUserId(int id){
        branch e = new branch();
        
        try{
            Connection con = branchData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from managers where userId =?");
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setUserId(rs.getInt("userId"));
                e.setManagerId(rs.getInt("managerId"));
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }

    public static List<branch> getAllBranch() {
        List<branch> list = new ArrayList<>();

        // It’s better to spell out your column names (and match exactly your schema)
        String sql = "SELECT branchId, managerId, branchName, branchLocation FROM branch";

        // Use try‑with‑resources so everything is closed automatically
        try (
                Connection con = branchData.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();) {
            while (rs.next()) {
                branch e = new branch();
                e.setBranchId(rs.getInt("branchId"));
                e.setManagerId(rs.getInt("managerId"));
                e.setBranchName(rs.getString("branchName"));
                e.setBranchLocation(rs.getString("branchLocation")); // match your column name

                list.add(e);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }

        return list;
    }

    public static List<agent> getAllAgentFromBranchID(int branchID) {
        List<agent> list = new ArrayList<>();

        // It’s better to spell out your column names (and match exactly your schema)
        String sql = "SELECT agentId, branchId, managerId, userId FROM agent";

        // Use try‑with‑resources so everything is closed automatically
        try (
                Connection con = branchData.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();) {
            while (rs.next()) {
                agent e = new agent();
                e.setAgentID(rs.getInt("agentId"));
                e.setBranchID(rs.getInt("branchId"));
                e.setManagerID(rs.getInt("managerId"));
                e.setUserID(rs.getInt("userId")); // match your column name

                list.add(e);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }

        return list;
    }
}
