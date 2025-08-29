<%-- 
    Document   : assign_route
    Created on : 15 Jul, 2025, 11:16:38 AM
    Author     : DELL
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Assign Route to Bus</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f0f4f8;
            padding: 40px;
        }
        h2 {
            text-align: center;
            color: #003366;
        }
        form {
            max-width: 500px;
            margin: 0 auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.1);
        }
        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }
        select, input {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        button {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            background-color: #007bff;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<h2>Assign Route to a Bus</h2>

<form action="AssignRoute" method="post">

    <!-- Select Bus -->
    <label for="bus_id">Select Bus:</label>
    <select name="bus_id" id="bus_id" required>
        <option value="">-- Select Bus --</option>
        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            try {
                con = new database.Dbconfig().getconnection();
                ps = con.prepareStatement("SELECT bus_id, bus_name FROM buses");
                rs = ps.executeQuery();
                while (rs.next()) {
        %>
            <option value="<%= rs.getString("bus_id") %>">
                <%= rs.getString("bus_id") %> - <%= rs.getString("bus_name") %>
            </option>
        <%
                }
            } catch (Exception e) {
                out.println("<option disabled>Error loading buses</option>");
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (con != null) con.close(); } catch (Exception e) {}
            }
        %>
    </select>

    <!-- Select Route -->
    <label for="route_id">Select Route:</label>
    <select name="route_id" id="route_id" required>
        <option value="">-- Select Route --</option>
        <%
            Connection con2 = null;
            PreparedStatement ps2 = null;
            ResultSet rs2 = null;
            try {
                con2 = new database.Dbconfig().getconnection();
                ps2 = con2.prepareStatement("SELECT route_id, route_name FROM routes");
                rs2 = ps2.executeQuery();
                while (rs2.next()) {
        %>
            <option value="<%= rs2.getInt("route_id") %>">
                <%= rs2.getInt("route_id") %> - <%= rs2.getString("route_name") %>
            </option>
        <%
                }
            } catch (Exception e) {
                out.println("<option disabled>Error loading routes</option>");
                e.printStackTrace();
            } finally {
                try { if (rs2 != null) rs2.close(); } catch (Exception e) {}
                try { if (ps2 != null) ps2.close(); } catch (Exception e) {}
                try { if (con2 != null) con2.close(); } catch (Exception e) {}
            }
        %>
    </select>

    <button type="submit">Assign Route</button>
</form>

</body>
</html>
