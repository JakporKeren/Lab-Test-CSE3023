package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import dao.SessionDAO;
import model.SessionBean;

@WebServlet("/BookSessionServlet")
public class BookSessionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private SessionDAO sessionDAO = new SessionDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String studentName = request.getParameter("student_name");
        String branchLocation = request.getParameter("branch_location");
        String lessonType = request.getParameter("lesson_type");
        
        // Default status configured to "Booked"
        SessionBean newSession = new SessionBean(studentName, branchLocation, lessonType, "Booked");
        
        sessionDAO.bookSession(newSession);
        
        // Redirecting directly to the Schedule Dashboard page
        response.sendRedirect("ScheduleServlet");
    }
}