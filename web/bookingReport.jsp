<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Booking Report</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: center; }
        th { background-color: #f2f2f2; }
        h2 { text-align: center; }
    </style>
</head>
<body>
    <h2>Bus Booking Report</h2>

    <%
        List<Map<String, String>> bookingList = (List<Map<String, String>>) request.getAttribute("bookingList");
        if (bookingList == null || bookingList.isEmpty()) {
    %>
        <p>No bookings found.</p>
    <%
        } else {
    %>
        <table>
            <tr>
                <th>Booking ID</th>
                <th>User ID</th>
                <th>Bus ID</th>
                <th>Seat Number</th>
                <th>Travel Date</th>
                <th>Source</th>
                <th>Destination</th>
                <th>Fare</th>
                <th>Passenger Name</th>
                <th>Age</th>
                <th>Gender</th>
                <th>Status</th>
            </tr>
            <%
                for (Map<String, String> row : bookingList) {
            %>
            <tr>
                <td><%= row.get("booking_id") %></td>
                <td><%= row.get("user_id") %></td>
                <td><%= row.get("bus_id") %></td>
                <td><%= row.get("seat_number") %></td>
                <td><%= row.get("travel_date") %></td>
                <td><%= row.get("source_stop") %></td>
                <td><%= row.get("destination_stop") %></td>
                <td><%= row.get("fare") %></td>
                <td><%= row.get("passenger_name") %></td>
                <td><%= row.get("age") %></td>
                <td><%= row.get("gender") %></td>
                <td><%= row.get("status") %></td>
            </tr>
            <% } %>
        </table>
    <%
        }
    %>
</body>
</html>
