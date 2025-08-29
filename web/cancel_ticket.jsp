<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Cancel Booking</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f0f0; padding: 40px; }
        .head {
            position: fixed;
            top: 0;
            left: 200px; /* Leaves space for sidebar */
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
            padding: 100px 40px 40px 40px; /* pushes content down below the fixed header */
        }
        .container {
    max-width: 700px;
    margin: auto;
    background: #ffffff;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 6px 25px rgba(0, 0, 0, 0.1);
    position: relative;
    top: 50%;
    transform: translateY(-50%);
}

/* Heading */
h2 {
    text-align: center;
    color: #2c3e50;
    margin-bottom: 20px;
}

/* Input and Button styling */
input, button {
    padding: 12px;
    width: 100%;
    margin-top: 12px;
    font-size: 15px;
    border-radius: 6px;
    box-sizing: border-box;
}

input {
    border: 1px solid #ccc;
    transition: border-color 0.3s;
}

input:focus {
    border-color: #2980b9;
    outline: none;
}

button {
    background-color: #2980b9;
    color: white;
    font-weight: bold;
    border: none;
    cursor: pointer;
    transition: background-color 0.3s;
}

button:hover {
    background-color: #2471a3;
}

/* Table styling */
table {
    width: 100%;
    margin-top: 20px;
    border-collapse: collapse;
}

th, td {
    padding: 10px;
    border-bottom: 1px solid #ccc;
    text-align: left;
    font-size: 14px;
}

/* Message boxes */
.message {
    margin-top: 20px;
    padding: 15px;
    border-radius: 6px;
    font-size: 15px;
}

.success {
    background: #d1f0e0;
    color: #1e8449;
}

.error {
    background: #f9d6d5;
    color: #c0392b;
}

.cancelled {
    color: #c0392b;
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
    <a href="view_ticket.jsp"><button>View-Ticket</button></a>
   
    <a href="index.html"><button>Logout</button></a>
</div>
<div class="container">
    <h2>Cancel Booking</h2>

    <!-- Step 1: Ask for Booking Ref -->
    <form method="get">
        <label>Enter Booking PNR:</label>
        <input type="text" name="booking_ref" value="${param.booking_ref}" required />
        <button type="submit">View Passengers</button>
    </form>

<%
    String bookingRef = request.getParameter("booking_ref");
    if (bookingRef != null) {
        Connection con = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bus", "root", "");

            // 🔄 Get booking_id using booking_ref
            int bookingId = 0;
            PreparedStatement lookup = con.prepareStatement("SELECT booking_id FROM bookingss WHERE booking_ref = ?");
            lookup.setString(1, bookingRef);
            ResultSet lookupRs = lookup.executeQuery();
            if (lookupRs.next()) {
                bookingId = lookupRs.getInt("booking_id");
            } else {
%>
                <p class="error">No booking found for reference <%= bookingRef %>.</p>
<%
                return;
            }

            // 🔄 Fetch passengers using booking_id
            PreparedStatement ps = con.prepareStatement("SELECT * FROM passengers WHERE booking_id = ?");
            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();

            if (!rs.isBeforeFirst()) {
%>
                <p class="error">No passengers found for booking reference <%= bookingRef %>.</p>
<%
            } else {
%>
    <form action="CancelTicket" method="post">
        <input type="hidden" name="booking_id" value="<%= bookingId %>" />
        <input type="hidden" name="booking_ref" value="<%= bookingRef %>" />
        <table>
            <tr>
                <th>Select</th>
                <th>Seat No</th>
                <th>Name</th>
                <th>Age</th>
                <th>Gender</th>
                <th>Status</th>
            </tr>
<%
                while (rs.next()) {
                    String seat = rs.getString("seat_number");
                    String name = rs.getString("passenger_name");
                    int age = rs.getInt("age");
                    String gender = rs.getString("gender");
                    String status = rs.getString("status");

                    if ("cancelled".equalsIgnoreCase(status)) {
%>
            <tr>
                <td class="cancelled">Cancelled</td>
                <td><%= seat %></td>
                <td><%= name %></td>
                <td><%= age %></td>
                <td><%= gender %></td>
                <td class="cancelled"><%= status %></td>
            </tr>
<%
                    } else {
%>
            <tr>
                <td><input type="checkbox" name="seat_number" value="<%= seat %>" /></td>
                <td><%= seat %></td>
                <td><%= name %></td>
                <td><%= age %></td>
                <td><%= gender %></td>
                <td><%= status %></td>
            </tr>
<%
                    }
                }
%>
        </table>
        <button type="submit">Cancel Selected Passengers</button>
    </form>
<%
            }
            con.close();
        } catch (Exception e) {
%>
            <p class="error">Error: <%= e.getMessage() %></p>
<%
        } finally {
            if (con != null) try { con.close(); } catch (Exception ignore) {}
        }
    }
%>

<c:if test="${not empty message}">
    <div class="message ${messageType}">${message}</div>
</c:if>

</div>
</body>
</html>
