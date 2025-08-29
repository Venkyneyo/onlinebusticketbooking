<%@ page import="java.util.*" %>
<%
    List<Map<String, String>> buses = (List<Map<String, String>>) request.getAttribute("buses");
%>

<html>
<head>
    <title>Bus Search Results</title>
</head>
<body>
<h2>Available Buses</h2>

<%
    if (buses != null && !buses.isEmpty()) {
%>
    <table border="1">
        <tr>
            <th>Bus Name</th>
            <th>Bus Number</th>
            <th>Departure</th>
            <th>Available Seats</th>
        </tr>
        <%
            for (Map<String, String> bus : buses) {
        %>
        <tr>
            <td><%= bus.get("bus_name") %></td>
            <td><%= bus.get("bus_number") %></td>
            <td><%= bus.get("departure_time") %></td>
            <td><%= bus.get("available_seats") %></td>
        </tr>
        <%
            }
        %>
    </table>
<%
    } else {
%>
    <p>No buses found for the selected route and date.</p>
<%
    }
%>
</body>
</html>
