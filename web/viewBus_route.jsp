<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Buses with Assigned Routes</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #eef1f5;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #222f3e;
            font-size: 28px;
            margin-bottom: 30px;
        }

        table {
            width: 95%;
            margin: 0 auto;
            border-collapse: collapse;
            background-color: #ffffff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 6px 16px rgba(0,0,0,0.08);
        }

        th, td {
            padding: 14px 18px;
            text-align: left;
        }

        th {
            background-color: #2f3542;
            color: #ffffff;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
        }

        td {
            border-bottom: 1px solid #f1f2f6;
            font-size: 15px;
            color: #2f3542;
        }

        tr:hover {
            background-color: #f1f2f6;
        }

        .no-data {
            text-align: center;
            color: #e74c3c;
            font-size: 18px;
            padding: 20px;
        }

        .btn-back {
            display: inline-block;
            margin: 40px auto 0;
            padding: 12px 24px;
            background-color: #1e90ff;
            color: white;
            font-size: 16px;
            text-decoration: none;
            border-radius: 8px;
            transition: background-color 0.3s ease;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .btn-back:hover {
            background-color: #0c7cd5;
        }
    </style>
</head>
<body>

<h2>Buses with Assigned Routes</h2>

<%
    try {
        Connection con = new database.Dbconfig().getconnection();

        String sql = "SELECT b.bus_id, b.bus_name, r.route_name, r.route_id " +
                     "FROM buses b " +
                     "JOIN assigned_routes ar ON b.bus_id = ar.bus_id " +
                     "JOIN routes r ON ar.route_id = r.route_id";

        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        boolean hasData = false;
%>
    <table>
        <tr>
            <th>Bus ID</th>
            <th>Bus Name</th>
            <th>Route Name</th>
            <th>Stops</th>
        </tr>
<%
        while (rs.next()) {
            hasData = true;
            String busId = rs.getString("bus_id");
            String busName = rs.getString("bus_name");
            String routeName = rs.getString("route_name");
            int routeId = rs.getInt("route_id");

            PreparedStatement stopPs = con.prepareStatement("SELECT stop_name FROM route_stops WHERE route_id = ? ORDER BY stop_order ASC");
            stopPs.setInt(1, routeId);
            ResultSet stopRs = stopPs.executeQuery();

            StringBuilder stops = new StringBuilder();
            while (stopRs.next()) {
                if (stops.length() > 0) stops.append(" → ");
                stops.append(stopRs.getString("stop_name"));
            }
%>
        <tr>
            <td><%= busId %></td>
            <td><%= busName %></td>
            <td><%= routeName %></td>
            <td><%= stops.toString() %></td>
        </tr>
<%
        }

        if (!hasData) {
%>
        <tr><td colspan="4" class="no-data">No assigned routes found.</td></tr>
<%
        }

        con.close();
    } catch (Exception e) {
%>
    <p class="no-data">Error: <%= e.getMessage() %></p>
<%
    }
%>
    </table>

    <div style="text-align: center;">
        <form action="admin_dashboard.jsp" method="get">
            <button class="btn-back">← Back to Dashboard</button>
        </form>
    </div>

</body>
</html>
