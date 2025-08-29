<%-- 
    Document   : view_buses
    Created on : 14 Jul, 2025, 4:51:31 PM
    Author     : DELL
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="database.Dbconfig"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <title>View All Buses</title>
    <style>
        body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f2f7fb;
    margin: 0;
    padding: 30px 20px;
}

h2 {
    text-align: center;
    color: #1b3c59;
    margin-bottom: 40px;
    font-size: 26px;
    text-transform: uppercase;
    letter-spacing: 1px;
}

/* Container to wrap table */
.table-wrapper {
    max-width: 1000px;
    margin: auto;
    background: #ffffff;
    padding: 25px 30px;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.07);
}

/* Table Styles */
table {
    width: 100%;
    border-collapse: collapse;
    margin: 0;
}

th {
    background-color: #007bff;
    color: #fff;
    padding: 14px 16px;
    font-size: 15px;
    text-align: center;
    border-top-left-radius: 8px;
    border-top-right-radius: 8px;
}

td {
    padding: 16px;
    text-align: center;
    border-bottom: 1px solid #eaeaea;
    font-size: 14px;
    color: #333;
    background-color: #fdfdfd;
}

/* Zebra striping */
tr:nth-child(even) td {
    background-color: #f3faff;
}

/* Hover effect */
tr:hover td {
    background-color: #e8f0ff;
    cursor: default;
}

/* Empty message */
.no-data {
    text-align: center;
    font-size: 18px;
    color: #999;
    margin-top: 40px;
}

.back-button {
    display: inline-block;          /* Inline block to prevent full width */
    margin: 20px auto;
    padding: 6px 14px;
    background: linear-gradient(90deg, #007bff, #0056b3);
    color: white;
    border-radius: 20px;
    text-decoration: none;
    font-weight: 500;
    font-size: 13px;
    box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    border: none;
}

.back-button:hover {
    background: linear-gradient(90deg, #0056b3, #003f7f);
    transform: translateY(-1px);
}

/* To center it */
.button-wrapper {
    text-align: center;
}



    </style>
</head>
    <body>

<h2>Registered Buses</h2>

<%
    try {
        Connection con = new Dbconfig().getconnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM buses");
        ResultSet rs = ps.executeQuery();

        boolean hasData = false;

        out.println("<table>");
        out.println("<tr><th>Bus ID</th><th>Bus Name</th><th>Source</th><th>Destination</th><th>Total Seats</th><th>Departure</th><th>Arrival</th><th>Fare</th></tr>");

        while (rs.next()) {
            hasData = true;
%>
<tr>
    <td><%= rs.getString("bus_id") %></td>
    <td><%= rs.getString("bus_name") %></td>
    <td><%= rs.getString("source") %></td>
    <td><%= rs.getString("destination") %></td>
    <td><%= rs.getInt("total_seats") %></td>
    <td><%= rs.getString("departure_time") %></td>
    <td><%= rs.getString("arrival_time") %></td>
    <td>₹<%= rs.getInt("fare") %></td>
</tr>
<%
        }
        out.println("</table>");

        if (!hasData) {
%>
<div class="no-data">No buses found in the system.</div>
<%
        }

        con.close();
    } catch (Exception e) {
%>
<div class="no-data" style="color: red;">Error: <%= e.getMessage() %></div>
<%
    }
%>
<div class="button-wrapper">
    <a href="admin_dashboard.jsp" class="back-button">Back</a>
</div>
</body>
</html>
