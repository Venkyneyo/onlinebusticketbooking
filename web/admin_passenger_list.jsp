<%@ page import="java.sql.*,java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <title>Passenger List by Bus ID and Date</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef2f3;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 90%;
            margin: auto;
            margin-top: 40px;
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #333;
        }

        form {
            text-align: center;
            margin-bottom: 30px;
        }

        input[type="text"], input[type="date"] {
            padding: 10px;
            width: 200px;
            margin: 5px;
        }

        button {
            padding: 10px 20px;
            background-color: #007BFF;
            border: none;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background-color: #0056b3;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #007BFF;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .no-result {
            text-align: center;
            color: red;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">Admin Dashboard</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar" aria-controls="adminNavbar" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="adminNavbar">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link" href="admin_bus_register.jsp">Add Bus</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="add_route.jsp">Add Route</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="assign_route.jsp">Assign Route</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="viewBus_route.jsp">View Buses</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="admin_passenger_list.jsp">View tickets</a>
                </li>
            </ul>
        </div>
    </div>
</nav>
<div class="container">
    <h2>Search Passenger List</h2>
    <form method="post">
        <input type="text" name="bus_id" placeholder="Enter Bus ID" required />
        <input type="date" name="travel_date" required />
        <button type="submit">Search</button>
    </form>

<%
    String busId = request.getParameter("bus_id");
    String travelDate = request.getParameter("travel_date");
    boolean found = false;

    if (busId != null && travelDate != null) {
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bus", "root", "");

            String query = "SELECT b.booking_ref, b.source_stop, b.destination_stop, p.seat_number, p.passenger_name, p.age, p.gender, p.fare " +
                           "FROM bookingss b JOIN passengers p ON b.booking_id = p.booking_id " +
                           "WHERE b.bus_id = ? AND b.travel_date = ? AND p.status != 'cancelled' " +
                           "ORDER BY p.seat_number ASC";
            pst = con.prepareStatement(query);
            pst.setString(1, busId);
            pst.setString(2, travelDate);
            rs = pst.executeQuery();

            if (rs.isBeforeFirst()) {
%>
    <table>
        <tr>
            <th>Booking Ref</th>
            <th>Source</th>
            <th>Destination</th>
            <th>Seat Number</th>
            <th>Passenger Name</th>
            <th>Age</th>
            <th>Gender</th>
            <th>Fare</th>
        </tr>
<%
                while (rs.next()) {
                    found = true;
%>
        <tr>
            <td><%= rs.getString("booking_ref") %></td>
            <td><%= rs.getString("source_stop") %></td>
            <td><%= rs.getString("destination_stop") %></td>
            <td><%= rs.getString("seat_number") %></td>
            <td><%= rs.getString("passenger_name") %></td>
            <td><%= rs.getInt("age") %></td>
            <td><%= rs.getString("gender") %></td>
            <td><%= rs.getInt("fare") %></td>
        </tr>
<%
                }
%>
    </table>

    <form action="DownloadPassengerCSVServlet" method="post" style="text-align:center; margin-top:20px;">
        <input type="hidden" name="bus_id" value="<%= busId %>" />
        <input type="hidden" name="travel_date" value="<%= travelDate %>" />
        <button type="submit">Download CSV</button>
    </form>
<%
            } else {
%>
    <p class="no-result">No passengers found for given Bus ID and Date.</p>
<%
            }

        } catch (Exception e) {
%>
    <p class="no-result">Error: <%= e.getMessage() %></p>
<%
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception ignored) {}
            if (pst != null) try { pst.close(); } catch (Exception ignored) {}
            if (con != null) try { con.close(); } catch (Exception ignored) {}
        }
    }
%>
</div>
</body>
</html>
