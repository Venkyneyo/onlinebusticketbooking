<%-- 
    Document   : select_seat
    Created on : 8 Jul, 2025, 11:33:18 AM
    Author     : DELL
--%>

<%@page import="java.util.HashSet"%>
<%@page import="java.util.Set"%>
<%@page import="database.Dbconfig"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
<head>
    <title>Select Seats</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef3f7;
            padding: 30px;
        }
        h2 {
            text-align: center;
            color: #003366;
        }
        .bus-layout {
    width: 500px;
    margin: auto;
}

.seat-row {
    display: flex;
    justify-content: center;
    margin: 10px 0;
}

.seat {
    width: 55px;
    height: 55px;
    background-color: #e0e0e0;
    margin: 4px;
    border-radius: 8px;
    font-weight: bold;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    transition: 0.3s;
}

.seat:hover {
    background-color: #d0d0d0;
}

.seat.selected {
    background-color: #28a745;
    color: white;
}

.seat.booked {
    background-color: #dc3545;
    color: white;
    cursor: not-allowed;
}

.aisle-space {
    width: 40px;
}

.door-symbol {
    width: 40px;
    height: 55px;
    font-size: 22px;
    display: flex;
    align-items: center;
    justify-content: center;
}




    </style>
    <script>
        function toggleSeat(id) {
            var div = document.getElementById(id);
            var checkbox = document.getElementById("cb_" + id);
            if (div.classList.contains("booked")) return;
            div.classList.toggle("selected");
            checkbox.checked = !checkbox.checked;
        }
    </script>
</head>
<body>

<h2>Select Your Seats</h2>

<%
    String bus_id = request.getParameter("bus_id");
    String travel_date = request.getParameter("travel_date");
    String source = request.getParameter("source");
    String destination = request.getParameter("destination");

    int totalSeats = 40;
    Set<String> bookedSeats = new HashSet<String>();

    try {
        Connection con = new Dbconfig().getconnection();

        // ✅ Updated: Get total seats from assigned_routes instead of buses
        PreparedStatement pst1 = con.prepareStatement("SELECT total_seats FROM assigned_routes WHERE bus_id = ?");
        pst1.setString(1, bus_id);
        ResultSet rs1 = pst1.executeQuery();
        if (rs1.next()) {
            totalSeats = rs1.getInt("total_seats");
        }

        // Get booked seats for this bus and date
        PreparedStatement pst2 = con.prepareStatement(
    "SELECT p.seat_number " +
    "FROM passengers p " +
    "JOIN bookingss b ON p.booking_id = b.booking_id " +
    "WHERE b.bus_id = ? AND b.travel_date = ? AND p.status = 'confirmed'"
);
pst2.setString(1, bus_id);
pst2.setString(2, travel_date);
ResultSet rs2 = pst2.executeQuery();
while (rs2.next()) {
    bookedSeats.add(rs2.getString("seat_number"));
}


        con.close();
    } catch (Exception e) {
        out.println("<h4 style='color:red;'>Error: " + e.getMessage() + "</h4>");
    }
%>


<form action="passengers_details.jsp" method="post">
    <input type="hidden" name="bus_id" value="<%= bus_id %>">
    <input type="hidden" name="travel_date" value="<%= travel_date %>">
    <input type="hidden" name="source" value="<%= source %>">
    <input type="hidden" name="destination" value="<%= destination %>">
    
<div class="bus-layout">
    <!-- Driver -->
    <div style="text-align: center; font-size: 24px; margin-bottom: 10px;">
        🕹 Driver
    </div>

    <% 
        for (int i = 1; i <= totalSeats; i += 4) {
    %>
    <div class="seat-row">
        <%-- Left 2 seats --%>
        <% for (int j = 0; j < 2; j++) {
            int seatNum = i + j;
            if (seatNum > totalSeats) break;
            String seatId = "S" + seatNum;
            boolean isBooked = bookedSeats.contains(seatId);
        %>
        <div id="<%= seatId %>" class="seat <%= isBooked ? "booked" : "" %>" onclick="toggleSeat('<%= seatId %>')">
            <%= seatId %>
            <input type="checkbox" name="seats" id="cb_<%= seatId %>" value="<%= seatId %>" style="display:none;" <%= isBooked ? "disabled" : "" %>>
        </div>
        <% } %>

        <div class="aisle-space"></div>

        <%-- Right 2 seats --%>
        <% for (int j = 2; j < 4; j++) {
            int seatNum = i + j;
            if (seatNum > totalSeats) break;
            String seatId = "S" + seatNum;
            boolean isBooked = bookedSeats.contains(seatId);
        %>
        <div id="<%= seatId %>" class="seat <%= isBooked ? "booked" : "" %>" onclick="toggleSeat('<%= seatId %>')">
            <%= seatId %>
            <input type="checkbox" name="seats" id="cb_<%= seatId %>" value="<%= seatId %>" style="display:none;" <%= isBooked ? "disabled" : "" %>>
        </div>
        <% } %>
    </div>
    <% } %>
</div>
<div style="text-align: center;">
    <button type="submit" style="
        padding: 14px 35px;
        background: linear-gradient(to right, #00c6ff, #0072ff);
        color: #fff;
        font-size: 16px;
        border: none;
        border-radius: 50px;
        cursor: pointer;
        font-weight: bold;
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    ">Proceed ➡️</button>
</div>


</form>

</body>
</html>
