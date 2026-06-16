/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

/**
 *
 * @author MP3 LECT
 */
import model.SessionBean;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.SessionBean;

public class SessionDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/drivesmart_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "";

   
    protected Connection getConnection() {

        Connection connection = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            connection = DriverManager.getConnection(
                    jdbcURL,
                    jdbcUsername,
                    jdbcPassword);

        } catch (Exception e) {
            e.printStackTrace();
        }

        return connection;
    }

 
    public void bookSession(SessionBean session) {

        String sql = "INSERT INTO Traning_Sessions "
                + "(student_name, branch_location, lesson_type, status) "
                + "VALUES (?, ?, ?, ?)";

        try {
            Connection connection = getConnection();

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, session.getStudentName());
            ps.setString(2, session.getBranchLocation());
            ps.setString(3, session.getLessonType());
            ps.setString(4, session.getStatus());

           int rows = ps.executeUpdate();
System.out.println(rows + " row inserted.");

            ps.close();
            connection.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<SessionBean> getAllSessions() {

        List<SessionBean> list = new ArrayList<>();

        String sql = "SELECT * FROM Traning_Sessions "
                + "ORDER BY branch_location ASC";

        try {
            Connection connection = getConnection();

            PreparedStatement ps = connection.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                SessionBean session = new SessionBean();

                session.setSessionId(rs.getInt("session_id"));
                session.setStudentName(rs.getString("student_name"));
                session.setBranchLocation(rs.getString("branch_location"));
                session.setLessonType(rs.getString("lesson_type"));
                session.setStatus(rs.getString("status"));

                list.add(session);
            }

            rs.close();
            ps.close();
            connection.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}