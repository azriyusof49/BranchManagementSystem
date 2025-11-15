/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package auth;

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
public class usersData {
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

    public static int save(users e) {
        int userInsertStatus = 0;
        int mgrInsertStatus  = 1;  // default to “not needed” success

        try (Connection con = usersData.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(username,password,fname,lname,role,email,phonenum) "
            + "VALUES (?,?,?,?,?,?,?)")) {

            // 1) Insert into users table
            ps.setString(1, e.getUsername());
            ps.setString(2, e.getPassword());
            ps.setString(3, e.getFname());
            ps.setString(4, e.getLname());
            ps.setString(5, e.getRole());
            ps.setString(6, e.getEmail());
            ps.setString(7, e.getPhonenum());
            userInsertStatus = ps.executeUpdate();  // >0 on success

            if (userInsertStatus <= 0) {
                // user insert failed
                return -1;
            }

            // 2) If role is MANAGER, also insert into managers table
            if ("Manager".equalsIgnoreCase(e.getRole())) {
                try (PreparedStatement fetchId = con.prepareStatement("SELECT LAST_INSERT_ID()");
                    ResultSet rs = fetchId.executeQuery()) {
                    if (rs.next()) {
                        int newUserId = rs.getInt(1);
                        try (PreparedStatement psMgr = con.prepareStatement(
                            "INSERT INTO managers(userId) VALUES (?)")) {
                            psMgr.setInt(1, newUserId);
                            mgrInsertStatus = psMgr.executeUpdate();  // >0 on success
                        }
                    } else {
                        // couldn't retrieve the generated userId
                        return -3;
                    }
                }

                if (mgrInsertStatus <= 0) {
                    // manager‐table insert failed
                    return -2;
                }
            }

        } catch (SQLException ex) {
            ex.printStackTrace();
            return -4;  // a database error occurred
        }

        // everything succeeded
        return 1;
    }


    public static int update(users e) {
        int updateStatus = 0;
        String oldRole = null;

        String fetchRoleSql = "SELECT role FROM users WHERE userId = ?";
        String updateSql    = "UPDATE users "
                            + "SET username = ?, password = ?, fname = ?, "
                            + "    lname = ?, role = ?, email = ?, phonenum = ? "
                            + "WHERE userId = ?";
        String countMgrSql  = "SELECT COUNT(*) FROM managers WHERE userId = ?";
        String insertMgrSql = "INSERT INTO managers(userId) VALUES(?)";
        String deleteMgrSql = "DELETE FROM managers WHERE userId = ?";

        try (Connection con = usersData.getConnection()) {
            // 1) Fetch the existing role
            try (PreparedStatement psFetch = con.prepareStatement(fetchRoleSql)) {
                psFetch.setInt(1, e.getUserId());
                try (ResultSet rs = psFetch.executeQuery()) {
                    if (rs.next()) {
                        oldRole = rs.getString("role");
                    } else {
                        // no such user
                        return -1;
                    }
                }
            }

            // 2) Perform the update on users table
            try (PreparedStatement psUpdate = con.prepareStatement(updateSql)) {
                psUpdate.setString(1, e.getUsername());
                psUpdate.setString(2, e.getPassword());
                psUpdate.setString(3, e.getFname());
                psUpdate.setString(4, e.getLname());
                psUpdate.setString(5, e.getRole());
                psUpdate.setString(6, e.getEmail());
                psUpdate.setString(7, e.getPhonenum());
                psUpdate.setInt(8, e.getUserId());
                updateStatus = psUpdate.executeUpdate();
            }

            if (updateStatus <= 0) {
                // update failed
                return -2;
            }

            boolean wasMgr = "Manager".equalsIgnoreCase(oldRole);
            boolean nowMgr = "Manager".equalsIgnoreCase(e.getRole());

            // 3) If role changed from non-Manager → Manager, insert
            if (!wasMgr && nowMgr) {
                // Ensure no duplicate
                try (PreparedStatement psCount = con.prepareStatement(countMgrSql)) {
                    psCount.setInt(1, e.getUserId());
                    try (ResultSet rs = psCount.executeQuery()) {
                        if (rs.next() && rs.getInt(1) == 0) {
                            try (PreparedStatement psIns = con.prepareStatement(insertMgrSql)) {
                                psIns.setInt(1, e.getUserId());
                                psIns.executeUpdate();
                            }
                        }
                    }
                }
            }
            // 4) If role changed from Manager → non-Manager, delete
            else if (wasMgr && !nowMgr) {
                try (PreparedStatement psDel = con.prepareStatement(deleteMgrSql)) {
                    psDel.setInt(1, e.getUserId());
                    psDel.executeUpdate();
                }
            }

        } catch (SQLException ex) {
            ex.printStackTrace();
            return -3;
        }

        return updateStatus;
    }


    public static int delete(int id) {
        int status = 0;
        try {
            Connection con = usersData.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM users WHERE userId = ?");

            ps.setInt(1, id);
            

            status = ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public static int deleteManager(int id) {
        int status = 0;
        try {
            Connection con = usersData.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM managers WHERE userId = ?");

            ps.setInt(1, id);
            

            status = ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public static users getUsersById(int id){
        users e = new users();
        
        try{
            Connection con = usersData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from users where userId=?");
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setUserId(rs.getInt(1));
                e.setUsername(rs.getString(2));
                e.setPassword(rs.getString(3));
                e.setFname(rs.getString(4));
                e.setLname(rs.getString(5));
                e.setRole(rs.getString(6));
                e.setEmail(rs.getString(7));
                e.setPhonenum(rs.getString(8));
                
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }

    public static users getManagerIdByUserId(int id){
        users e = new users();
        
        try{
            Connection con = usersData.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from managers where userId=?");
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                e.setManagerId(rs.getInt(1));
                e.setUserId(rs.getInt(2));
            }
            con.close();
        }catch(Exception ex){
            ex.printStackTrace();
        }
        
        return e;
    }

    public static users getUsersByAuth(String username, String password) {
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
        users e = new users();
        try (Connection con = usersData.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    
                    e.setUserId(rs.getInt("userId"));
                    e.setUsername(rs.getString("username"));
                    e.setPassword(rs.getString("password"));
                    e.setFname(rs.getString("fname"));
                    e.setLname(rs.getString("lname"));
                    e.setRole(rs.getString("role"));
                    e.setEmail(rs.getString("email"));
                    e.setPhonenum(rs.getString("phonenum"));
                    
                }
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return e;  // no match
    }


    public static List<users> getAllUsers() {
        List<users> list = new ArrayList<>();

        // It’s better to spell out your column names (and match exactly your schema)
        String sql = "SELECT * FROM users";

        // Use try‑with‑resources so everything is closed automatically
        try (
                Connection con = usersData.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();) {
            while (rs.next()) {
                users e = new users();
                e.setUserId(rs.getInt(1));
                e.setUsername(rs.getString(2));
                e.setPassword(rs.getString(3));
                e.setFname(rs.getString(4));
                e.setLname(rs.getString(5));
                e.setRole(rs.getString(6));
                e.setEmail(rs.getString(7));
                e.setPhonenum(rs.getString(8));

                list.add(e);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }

        return list;
    }
}
