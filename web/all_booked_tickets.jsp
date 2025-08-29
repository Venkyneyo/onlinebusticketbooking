<%-- 
    Document   : all_booked_tickets
    Created on : 15 Jul, 2025, 6:45:04 PM
    Author     : DELL
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="database.Dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <title>All Booked Tickets</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f3f5;
        }
        .container {
            width: 90%;
            margin: 40px auto;
            padding: 25px;
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 0 12px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        th, td {
            padding: 10px 12px;
            border: 1px solid #ccc;
            text-align: center;
        }
        th {
            background-color: #2980b9;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        a.button {
            padding: 6px 12px;
            background: #2ecc71;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }
        a.button:hover {
            background: #27ae60;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>All Booked Tickets</h2>

    <table>
        <tr>
            <th>Ticket ID</th>
            <th>Travel Date</th>
            <th>Bus Name</th>
            <th>Bus Number</th>
            <th>From</th>
            <th>To</th>
            <th>Total Seats</th>
            <th>Total Fare</th>
            <th>Action</th>
        </tr>
        <%
            try {
                Connection con = new Dbconfig().getconnection();
                PreparedStatement ps = con.prepareStatement(
                    "SELECT t.ticket_id, t.travel_date, t.source, t.destination, t.total_seats, t.total_fare, " +
                    "b.bus_name, b.bus_number " +
                    "FROM tickets t JOIN buses b ON t.bus_id = b.bus_id ORDER BY t.ticket_id DESC"
                );
                ResultSet rs = ps.executeQuery();

                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
        %>
        <tr>
            <td><%= rs.getInt("ticket_id") %></td>
            <td><%= rs.getDate("travel_date") %></td>
            <td><%= rs.getString("bus_name") %></td>
            <td><%= rs.getString("bus_number") != null ? rs.getString("bus_number") : "-" %></td>
            <td><%= rs.getString("source") %></td>
            <td><%= rs.getString("destination") %></td>
            <td><%= rs.getInt("total_seats") %></td>
            <td>₹<%= rs.getInt("total_fare") %></td>
            <td>
                <a class="button" href="view_tickets.jsp?ticket_id=<%= rs.getInt("ticket_id") %>">View</a>
            </td>
        </tr>
        <%
                }

                if (!hasData) {
        %>
        <tr><td colspan="9">No tickets found.</td></tr>
        <%
                }

                rs.close();
                ps.close();
                con.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='9' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</div>
</body>

</html>
