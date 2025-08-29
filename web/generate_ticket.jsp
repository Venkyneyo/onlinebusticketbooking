<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Ticket</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f0f8ff;
        }

        .head {
            position: fixed;
            top: 0;
            left: 200px;
            right: 0;
            height: 70px;
            background: linear-gradient(to right, #003366, #0055a5);
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            font-weight: bold;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            z-index: 1001;
        }

        .menu {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 200px;
            background: #003366;
            padding-top: 80px;
            display: flex;
            flex-direction: column;
            align-items: center;
            box-shadow: 2px 0 6px rgba(0,0,0,0.1);
            z-index: 1000;
        }

        .menu a {
            width: 100%;
            text-align: center;
            margin: 10px 0;
        }

        .menu button {
            width: 90%;
            background: rgba(255,255,255,0.1);
            color: #fff;
            border: 2px solid #fff;
            padding: 10px 0;
            border-radius: 20px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .menu button:hover {
            background-color: #fff;
            color: #003366;
        }

        .main-content {
            margin-left: 220px;
            padding: 100px 40px 40px 40px;
        }

        h2 {
            color: #003366;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            border: 1px solid #999;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #006699;
            color: white;
        }

        .error {
            color: red;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="head">QUICKBUS Reservation System</div>

<div class="menu">
    <a href="search_bus.jsp"><button>Home</button></a>
    <a href="about.jsp"><button>About Us</button></a>
    <a href="contact.jsp"><button>Contact Us</button></a>
    <a href="search_bus.jsp"><button>Reservation</button></a>
    <a href="view_ticket.jsp"><button>All Tickets</button></a>
    
    <a href="index.html"><button>Logout</button></a>
</div>

<div class="main-content">
    <h2>Ticket Details</h2>

<%
    HttpSession session1 = request.getSession();
    String user = (String) session1.getAttribute("userEmail");
    String bookingRef = request.getParameter("booking_ref");

    if (user != null && bookingRef != null && !bookingRef.trim().isEmpty()) {
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet bookingRs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bus", "root", "");

            String bookingQuery = "SELECT * FROM bookingss WHERE booking_ref = ? AND user_id = ?";
            pst = con.prepareStatement(bookingQuery);
            pst.setString(1, bookingRef);
            pst.setString(2, user);
            bookingRs = pst.executeQuery();

            if (bookingRs.next()) {
                int bookingId = bookingRs.getInt("booking_id");
%>

    <h3>Booking Information</h3>
    <table>
        <tr><th>Booking ID</th><td><%= bookingId %></td></tr>
        <tr><th>Bus ID</th><td><%= bookingRs.getString("bus_id") %></td></tr>
        <tr><th>Travel Date</th><td><%= bookingRs.getDate("travel_date") %></td></tr>
        <tr><th>From</th><td><%= bookingRs.getString("source_stop") %></td></tr>
        <tr><th>To</th><td><%= bookingRs.getString("destination_stop") %></td></tr>
        <tr><th>Total Fare</th><td><%= bookingRs.getInt("total_fare") %></td></tr>
        <tr><th>Booking Time</th><td><%= bookingRs.getTimestamp("booking_time") %></td></tr>
        <tr><th>Booking Ref</th><td><%= bookingRef %></td></tr>
    </table>

    <h3>Passenger Details</h3>
    <table>
        <tr>
            <th>Passenger Name</th>
            <th>Age</th>
            <th>Gender</th>
            <th>Seat Number</th>
            <th>Fare</th>
            <th>Status</th>
        </tr>

<%
                PreparedStatement ppst = con.prepareStatement("SELECT * FROM passengers WHERE booking_id = ?");
                ppst.setInt(1, bookingId);
                ResultSet passengerRs = ppst.executeQuery();

                while (passengerRs.next()) {
%>
        <tr>
            <td><%= passengerRs.getString("passenger_name") %></td>
            <td><%= passengerRs.getInt("age") %></td>
            <td><%= passengerRs.getString("gender") %></td>
            <td><%= passengerRs.getString("seat_number") %></td>
            <td><%= passengerRs.getInt("fare") %></td>
            <td><%= passengerRs.getString("status") %></td>
        </tr>
<%
                }
                passengerRs.close();
                ppst.close();
            } else {
%>
    <p class="error">❌ No ticket found for booking reference: <strong><%= bookingRef %></strong></p>
<%
            }
        } catch (Exception e) {
%>
    <p class="error">Error: <%= e.getMessage() %></p>
<%
        } finally {
            if (bookingRs != null) bookingRs.close();
            if (pst != null) pst.close();
            if (con != null) con.close();
        }
    } else {
%>
    <p class="error">❌ Invalid request. Please log in and select a valid ticket.</p>
<%
    }
%>

</div>
</body>
</html>
