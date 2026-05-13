/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab_6.com;
import java.sql.*;

public class MarathonDAO {
    public int insertMarathon(Marathon marathon) {
        int result = 0;
        try {
            Connection con = Database.getConnection();
            String sql = "INSERT INTO marathon (icno, name, category, fee) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, marathon.getIcno());
            ps.setString(2, marathon.getName());
            ps.setString(3, marathon.getCategory());
            ps.setDouble(4, marathon.getFee());
            
            result = ps.executeUpdate();
            Database.closeConnection(con);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }
}