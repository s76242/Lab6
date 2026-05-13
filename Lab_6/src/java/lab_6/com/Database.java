/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab_6.com;
import java.sql.*;

public class Database {
    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/csa3203", "root", "");
    }
    
    public static void closeConnection(Connection con) {
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
}