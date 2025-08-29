<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="database.Dbconfig" %>

<!DOCTYPE html>
<html>
<head>
    <title>Ticket Details</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f8f9fa; padding: 20px; }
        .ticket-box { background: #fff; padding: 30px; border-radius: 12px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #007bff; }
        .info { margin-bottom: 10px; }
    </style>
</head>
<body>
<div class="container">
    <div class="ticket-box">
        <%
            String bookingId = request.getParameter("booking_id");
            Connection conn = null;
            PreparedStatement pst = null;
            ResultSet rs = null;

            try {
                conn = Dbconfig.getConnect();
                pst = conn.prepareStatement("SELECT b.booking_id, b.booking_ref, b.travel_date, bu.bus_name, bu.bus_type, r.source, r.destination FROM bookings b JOIN buses bu ON b.bus_id = bu.bus_id JOIN routes r ON bu.route_id = r.route_id WHERE b.booking_id = ?");
                pst.setString(1, bookingId);
                rs = pst.executeQuery();

                if (rs.next()) {
        %>
            <h2>Ticket Details</h2>
            <div class="info"><strong>Booking Reference:</strong> <%= rs.getString("booking_ref") %></div>
            <div class="info"><strong>Booking ID:</strong> <%= rs.getInt("booking_id") %></div>
            <div class="info"><strong>Travel Date:</strong> <%= rs.getString("travel_date") %></div>
            <div class="info"><strong>Bus:</strong> <%= rs.getString("bus_name") %> (<%= rs.getString("bus_type") %>)</div>
            <div class="info"><strong>From:</strong> <%= rs.getString("source") %></div>
            <div class="info"><strong>To:</strong> <%= rs.getString("destination") %></div>
        <%
                } else {
        %>
            <h3 style="color:red;">No ticket found with the given booking ID.</h3>
        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
        %>
            <h3 style="color:red;">Error fetching ticket details.</h3>
        <%
            } finally {
                if (rs != null) rs.close();
                if (pst != null) pst.close();
                if (conn != null) conn.close();
            }
        %>
    </div>
</div>
</body>
</html>
