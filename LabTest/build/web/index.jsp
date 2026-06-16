<%-- 
    Document   : index
    Created on : 16 Jun 2026, 2:59:52 PM
    Author     : MP3 LECT
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>DriveSmart Academy - Home</title>
</head>
<body>
   
    <%@ include file="header.html" %>
    
    <div style="max-width: 600px; margin: 40px auto; text-align: center;">
        <h2>Welcome to the Centralized Management Portal</h2>
        <p>Please select a functional module below to get started:</p>
        <br>
        <p>
            <a href="book_session.jsp" style="padding: 10px 20px; background-color: #007BFF; color: white; text-decoration: none; border-radius: 5px; margin-right: 15px;">
                Booking Form Module
            </a>
            <a href="ScheduleServlet" style="padding: 10px 20px; background-color: #28A745; color: white; text-decoration: none; border-radius: 5px;">
                Schedule Dashboard
            </a>
        </p>
    </div>


    <%@ include file="footer.jsp" %>
</body>
</html>