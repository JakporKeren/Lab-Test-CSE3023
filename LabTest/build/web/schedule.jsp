<%-- 
    Document   : schedule
    Created on : 16 Jun 2026, 3:04:47 PM
    Author     : MP3 LECT
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- Importing the Model package list for Java Standard Compilation context if using Scriptlet fallback -->
<%@ page import="java.util.List, model.SessionBean" %>
<!DOCTYPE html>
<html>
<head>
    <title>Centralized Training Schedule</title>
</head>
<body>
    <%@ include file="header.html" %>

    <div style="max-width: 800px; margin: 30px auto;">
        <h2>Training Schedule Dashboard</h2>
        <table border="1" cellpadding="10" cellspacing="0" style="width: 100%; border-collapse: collapse; text-align: left;">
            <thead style="background-color: #f2f2f2;">
                <tr>
                    <th>Session ID</th>
                    <th>Student Name</th>
                    <th>Branch Location</th>
                    <th>Lesson Type</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<SessionBean> sessionList = (List<SessionBean>) request.getAttribute("sessionList");
                    if (sessionList != null && !sessionList.isEmpty()) {
                        for (SessionBean s : sessionList) {
                %>
                <tr>
                    <td><%= s.getSessionId() %></td>
                    <td><%= s.getStudentName() %></td>
                    <td><%= s.getBranchLocation() %></td>
                    <td><%= s.getLessonType() %></td>
                    <td>
                        <span style="font-weight: bold; color: <%= "Completed".equals(s.getStatus()) ? "green" : "orange" %>;">
                            <%= s.getStatus() %>
                        </span>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="5" style="text-align: center; color: gray;">No training sessions scheduled yet.</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
        <p style="margin-top: 20px;">
            <a href="index.jsp">Back to Main Dashboard</a> | <a href="book_session.jsp">Add New Booking</a>
        </p>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>
