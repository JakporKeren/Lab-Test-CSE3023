<%-- 
    Document   : book_session
    Created on : 16 Jun 2026, 3:02:11 PM
    Author     : MP3 LECT
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Book a Session</title>
</head>
<body>
    <%@ include file="header.html" %>

    <div style="max-width: 500px; margin: 30px auto;">
        <h2>Book a Training Session</h2>
        <form action="BookSessionServlet" method="POST">
            <p>
                <label>Student Name:</label><br>
                <input type="text" name="student_name" required style="width:100%; padding:8px;">
            </p>
            <p>
                <label>Branch Location:</label><br>
                <select name="branch_location" required style="width:100%; padding:8px;">
                    <option value="Kuala Lumpur">Kuala Lumpur</option>
                    <option value="Penang">Penang</option>
                    <option value="Johor">Johor</option>
                </select>
            </p>
            <p>
                <label>Lesson Type:</label><br>
                <select name="lesson_type" required style="width:100%; padding:8px;">
                    <option value="Manual Car">Manual Car</option>
                    <option value="Automatic Car">Automatic Car</option>
                    <option value="Motorcycle">Motorcycle</option>
                </select>
            </p>
            <p>
                <button type="submit" style="padding: 10px 20px; cursor: pointer;">Submit Booking</button>
                <a href="index.jsp" style="margin-left: 15px;">Back to Home</a>
            </p>
        </form>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>