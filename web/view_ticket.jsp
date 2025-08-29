<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Tickets</title>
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

        .action-button {
            padding: 5px 10px;
            background-color: #006699;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
        }

        .action-button:hover {
            background-color: #004d80;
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
    <a href="view_ticket.jsp"><button>View Ticket</button></a>

    <a href="index.html"><button>Logout</button></a>
</div>

<div class="main-content">
    <h2>All Your Tickets</h2>

<%
    HttpSession session1 = request.getSession();
    String user = (String) session1.getAttribute("userEmail");

    if (user != null && !user.trim().isEmpty()) {
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bus", "root", "");

            String query = "SELECT * FROM bookingss WHERE user_id = ? ORDER BY booking_time DESC";
            pst = con.prepareStatement(query);
            pst.setString(1, user);
            rs = pst.executeQuery();

            boolean hasResults = false;
%>

    <table>
        <tr>
            <th>Booking ID</th>
            <th>Booking Ref</th>
            <th>Bus ID</th>
            <th>Travel Date</th>
            <th>From</th>
            <th>To</th>
            <th>Total Fare</th>
            <th>Booking Time</th>
            <th>View</th>
            <th>Cancel</th>
        </tr>

<%
            while (rs.next()) {
                hasResults = true;
                String bookingRef = rs.getString("booking_ref");
%>
        <tr>
            <td><%= rs.getInt("booking_id") %></td>
            <td><%= bookingRef %></td>
            <td><%= rs.getString("bus_id") %></td>
            <td><%= rs.getDate("travel_date") %></td>
            <td><%= rs.getString("source_stop") %></td>
            <td><%= rs.getString("destination_stop") %></td>
            <td><%= rs.getInt("total_fare") %></td>
            <td><%= rs.getTimestamp("booking_time") %></td>
            <td>
                <a class="action-button" href="generate_ticket.jsp?booking_ref=<%= bookingRef %>">View</a>
            </td>
            <td>
                <a class="action-button" href="cancel_ticket.jsp?booking_ref=<%= bookingRef %>">Cancel</a>
            </td>
        </tr>
<%
            }

            if (!hasResults) {
%>
        <tr>
            <td colspan="10" class="error">❌ No bookings found for your account.</td>
        </tr>
<%
            }
        } catch (Exception e) {
%>
        <p class="error">Error: <%= e.getMessage() %></p>
<%
        } finally {
            if (rs != null) rs.close();
            if (pst != null) pst.close();
            if (con != null) con.close();
        }
    } else {
%>
        <p class="error">❌ User session not found. Please log in again.</p>
<%
    }
%>

</table>
</div>
</body>
</html>
