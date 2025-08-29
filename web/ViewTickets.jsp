<%-- 
    Document   : ViewTickets
    Created on : 8 Jul, 2025, 6:46:39 PM
    Author     : DELL
--%>

<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.Dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>View Tickets</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f0f4f7;
            padding: 30px;
            margin: 0;
        }

        h2 {
            text-align: center;
            color: #003366;
            margin-bottom: 30px;
        }
body {
    background: linear-gradient(to right, #dfe9f3, #ffffff);
    font-family: 'Segoe UI', sans-serif;
    margin: 0;
    padding: 0;
}

.bus-search-box {
    max-width: 400px;
    margin: 80px auto;
    padding: 30px 35px;
    background: #ffffff;
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    animation: fadeIn 0.6s ease-in;
}

.bus-search-box h2 {
    text-align: center;
    color: #0072ff;
    margin-bottom: 25px;
    font-size: 22px;
}

.input-wrapper {
    margin-bottom: 20px;
}

.input-wrapper label {
    font-weight: 600;
    display: block;
    margin-bottom: 6px;
    color: #333;
}

.input-wrapper i {
    margin-right: 8px;
    color: #007bff;
}

input[type="text"],
input[type="date"] {
    width: 100%;
    padding: 12px;
    border-radius: 10px;
    border: 1px solid #ccc;
    font-size: 14px;
    transition: border 0.3s;
}

input:focus {
    border-color: #007bff;
    outline: none;
    box-shadow: 0 0 0 3px rgba(0,123,255,0.1);
}

button {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 10px;
    font-size: 16px;
    font-weight: bold;
    background: linear-gradient(to right, #00c6ff, #0072ff);
    color: white;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

button i {
    margin-right: 8px;
}

button:hover {
    background: linear-gradient(to right, #0072ff, #0056b3);
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(30px); }
    to { opacity: 1; transform: translateY(0); }
}


        .ticket-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
        }

        .ticket {
            background-color: white;
            border-left: 6px solid #003366;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            padding: 20px;
            width: 320px;
            position: relative;
        }

        .ticket h3 {
            margin-top: 0;
            color: #003366;
        }

        .ticket p {
            margin: 8px 0;
            font-size: 14px;
        }

        .ticket .status {
            font-weight: bold;
            padding: 6px 10px;
            border-radius: 6px;
            background-color: #28a745;
            color: white;
            display: inline-block;
        }

        .ticket .cancel-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 8px 14px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 10px;
        }

        .ticket .cancel-btn:hover {
            background-color: #c82333;
        }

        .ticket .info {
            margin-top: 10px;
            font-size: 13px;
            color: #555;
        }
    </style>
</head>
<body>

<h2>View Tickets</h2>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<form method="get" class="bus-search-box">
    <h2><i class="fas fa-bus-alt"></i> Search Bus by ID</h2>

    <div class="input-wrapper">
        <label><i class="fas fa-id-badge"></i> Bus ID:</label>
        <input type="text" name="bus_id" placeholder="E.g., KSRTC101" required>
    </div>

    <div class="input-wrapper">
        <label><i class="fas fa-calendar-alt"></i> Travel Date:</label>
        <input type="date" name="travel_date" required>
    </div>

    <button type="submit"><i class="fas fa-search"></i> Search</button>
</form>



<div class="ticket-container">
<%
    String busId = request.getParameter("bus_id");
    String travelDate = request.getParameter("travel_date");

    if ((busId != null && !busId.isEmpty()) || (travelDate != null && !travelDate.isEmpty())) {
        try {
            Connection con = new Dbconfig().getconnection();
            String query = "SELECT * FROM bookings WHERE 1=1";

            if (busId != null && !busId.isEmpty()) {
                query += " AND bus_id = '" + busId + "'";
            }
            if (travelDate != null && !travelDate.isEmpty()) {
                query += " AND travel_date = '" + travelDate + "'";
            }

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(query);

            boolean found = false;
            while (rs.next()) {
                found = true;
                String status = rs.getString("status");
%>
    <div class="ticket">
        <h3>Ticket ID: <%= rs.getString("booking_id") %></h3>
        <p><strong>Passenger:</strong> <%= rs.getString("passenger_name") %></p>
        <p><strong>Bus ID:</strong> <%= rs.getString("bus_id") %></p>
        <p><strong>Seat No:</strong> <%= rs.getString("seat_number") %></p>
        <p><strong>From:</strong> <%= rs.getString("source") %> → <strong>To:</strong> <%= rs.getString("destination") %></p>
        <p><strong>Date:</strong> <%= rs.getString("travel_date") %></p>
        <p class="status"><%= status %></p>
        <form action="CancelTicket" method="post" style="display:inline;">
    <input type="hidden" name="booking_id" value="<%= rs.getString("booking_id") %>">
    <button type="submit" onclick="return confirm('Are you sure you want to cancel this ticket?');">Cancel</button>
</form>

        <% if ("Booked".equalsIgnoreCase(status)) { %>
            <form action="CancelTicket" method="post">
                <input type="hidden" name="ticket_id" value="<%= rs.getString("booking_id") %>">
                <button type="submit" class="cancel-btn">Cancel Ticket</button>
            </form>
        <% } %>
    </div>
        
<%
            }
            if (!found) {
                out.println("<p style='text-align:center; color:red;'>No tickets found.</p>");
            }
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
        }
        
    }
%>
</div>

</body>
</html>
