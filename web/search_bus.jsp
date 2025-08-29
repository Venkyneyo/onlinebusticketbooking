<%-- 
    Document   : search_bus.jsp
    Created on : 8 Jul, 2025
    Author     : DELL
--%>

<%@page import="java.sql.*"%>
<%@page import="database.Dbconfig"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Book a Bus | Travel Portal</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; margin: 0; padding: 0; background: linear-gradient(145deg, #dfe9f3, #ffffff); }
        .head { background: linear-gradient(to right, #003366, #0055a5); color: #fff; padding: 25px 0; text-align: center; font-size: 28px; font-weight: bold; letter-spacing: 1px; box-shadow: 0 4px 10px rgba(0,0,0,0.2); }
        .menu { position: fixed; top: 0; left: 0; height: 100vh; width: 200px; background: #003366; padding-top: 80px; display: flex; flex-direction: column; align-items: center; box-shadow: 2px 0 6px rgba(0,0,0,0.1); z-index: 1000; }
        .menu a { width: 100%; text-align: center; margin: 10px 0; }
        .menu button { width: 90%; background: rgba(255,255,255,0.1); color: #fff; border: 2px solid #fff; padding: 10px 0; border-radius: 20px; font-weight: 600; cursor: pointer; transition: 0.3s ease; }
        .menu button:hover { background-color: #fff; color: #003366; }
        h2 { text-align: center; color: #003366; margin-top: 30px; font-size: 26px; }

        .card-form { max-width: 500px; margin: 40px auto; background: rgba(255,255,255,0.7); backdrop-filter: blur(10px); border-radius: 16px; box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1); padding: 30px; }
        .card-form label { font-weight: bold; color: #003366; margin-bottom: 8px; display: block; }
        .card-form .field { display: flex; align-items: center; margin-bottom: 20px; border: 1px solid #ccc; border-radius: 10px; padding: 10px; background: white; }
        .card-form .field i { margin-right: 10px; color: #007bff; }
        .card-form input { border: none; flex: 1; font-size: 14px; outline: none; background: transparent; }
        .card-form button { width: 100%; background: linear-gradient(to right, #007bff, #00c6ff); padding: 12px; border: none; border-radius: 8px; color: white; font-weight: bold; font-size: 16px; cursor: pointer; transition: transform 0.2s; }
        .card-form button:hover { transform: translateY(-2px); background: linear-gradient(to right, #0056b3, #00aaff); }

        .bus-card { background: rgba(255,255,255,0.85); backdrop-filter: blur(8px); border-radius: 16px; margin: 30px auto; padding: 25px 30px; max-width: 850px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); transition: transform 0.3s ease; }
        .bus-card:hover { transform: scale(1.02); }
        .bus-info { border-bottom: 1px solid #e0e0e0; padding-bottom: 12px; margin-bottom: 12px; }
        .bus-info h3 { color: #003366; font-size: 22px; margin-bottom: 6px; }
        .bus-info p { color: #444; font-size: 15px; margin: 4px 0; }

        .bus-details { display: flex; justify-content: space-between; flex-wrap: wrap; align-items: center; margin-top: 15px; }
        .bus-details p { font-size: 15px; margin: 8px 0; }
        .available { background-color: #e7f9ee; color: #28a745; font-weight: bold; padding: 4px 10px; border-radius: 20px; }
        .low { background-color: #fbeaea; color: #dc3545; font-weight: bold; padding: 4px 10px; border-radius: 20px; }
        .book-now { padding: 12px 24px; background: linear-gradient(to right, #28a745, #43e97b); color: white; text-decoration: none; border-radius: 30px; font-weight: bold; font-size: 15px; transition: all 0.3s ease; }
        .book-now:hover { background: #218838; transform: scale(1.05); }

        .error { text-align: center; color: red; font-weight: bold; font-size: 16px; margin-top: 30px; }

        @media (max-width: 768px) {
            .bus-details { flex-direction: column; align-items: flex-start; gap: 10px; }
            .book-now { width: 100%; text-align: center; }
        }
    </style>
</head>
<body>

    <div class="head">
        QUICKBUS Reservation System
    </div>

    <div class="menu">
        <a href="search_bus.jsp"><button>Home</button></a>
        <a href="about.jsp"><button>About Us</button></a>
        <a href="contact.jsp"><button>Contact Us</button></a>
        <a href="search_bus.jsp"><button>Reservation</button></a>
        <a href="view_ticket.jsp"><button>View-Ticket</button></a>
        
        <a href="index.html"><button>Logout</button></a>
    </div>

    <h2>Find and Book Your Bus</h2>

    <form method="post" class="card-form">
        <label>From:</label>
        <div class="field"><i class="fas fa-map-marker-alt"></i><input type="text" name="source" placeholder="Enter Source City" required></div>

        <label>To:</label>
        <div class="field"><i class="fas fa-location-arrow"></i><input type="text" name="destination" placeholder="Enter Destination City" required></div>

        <label>Travel Date:</label>
        <div class="field"><i class="fas fa-calendar-alt"></i><input type="date" name="travel_date" required></div>

        <button type="submit">Search Buses</button>
    </form>

<%
    String source = request.getParameter("source");
    String destination = request.getParameter("destination");
    String travelDate = request.getParameter("travel_date");

    if (source != null && destination != null && travelDate != null 
        && !source.trim().isEmpty() && !destination.trim().isEmpty()) {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = new Dbconfig().getconnection();

            // Get buses/routes matching source -> destination with stop_order condition
            String sql = "SELECT ar.bus_id, ar.route_id, r.route_name, ar.id AS assigned_route_id " +
                         "FROM assigned_routes ar " +
                         "JOIN routes r ON ar.route_id = r.route_id " +
                         "JOIN route_stops rs1 ON r.route_id = rs1.route_id AND rs1.stop_name = ? " +
                         "JOIN route_stops rs2 ON r.route_id = rs2.route_id AND rs2.stop_name = ? " +
                         "WHERE rs1.stop_order < rs2.stop_order";

            ps = con.prepareStatement(sql);
            ps.setString(1, source.trim());
            ps.setString(2, destination.trim());

            rs = ps.executeQuery();

            boolean found = false;

            while (rs.next()) {
                found = true;

                String busId = rs.getString("bus_id");
                int routeId = rs.getInt("route_id");
                String routeName = rs.getString("route_name");
                String assignedRouteId = rs.getString("assigned_route_id");

                // Get stop_order for source and destination
                PreparedStatement psOrders = con.prepareStatement(
                    "SELECT stop_order FROM route_stops WHERE route_id = ? AND stop_name = ?"
                );
                psOrders.setInt(1, routeId);
                psOrders.setString(2, source.trim());
                ResultSet rsSourceOrder = psOrders.executeQuery();

                int sourceOrder = -1;
                if (rsSourceOrder.next()) {
                    sourceOrder = rsSourceOrder.getInt("stop_order");
                }
                rsSourceOrder.close();

                psOrders.setString(2, destination.trim());
                ResultSet rsDestOrder = psOrders.executeQuery();

                int destOrder = -1;
                if (rsDestOrder.next()) {
                    destOrder = rsDestOrder.getInt("stop_order");
                }
                rsDestOrder.close();
                psOrders.close();

                // Calculate total fare
                int totalFare = 0;
                if (sourceOrder != -1 && destOrder != -1 && sourceOrder < destOrder) {
                    PreparedStatement psFareSum = con.prepareStatement(
                        "SELECT SUM(fare_to_next) AS total_fare FROM route_stops " +
                        "WHERE route_id = ? AND stop_order >= ? AND stop_order < ?"
                    );
                    psFareSum.setInt(1, routeId);
                    psFareSum.setInt(2, sourceOrder);
                    psFareSum.setInt(3, destOrder);

                    ResultSet rsFare = psFareSum.executeQuery();
                    if (rsFare.next()) {
                        totalFare = rsFare.getInt("total_fare");
                    }
                    rsFare.close();
                    psFareSum.close();
                }

                // Get departure time from source and arrival time at destination
                String departureTime = "N/A";
                String arrivalTime = "N/A";

                if (sourceOrder != -1 && destOrder != -1) {
                    PreparedStatement psTimes = con.prepareStatement(
                        "SELECT stop_order, stop_time FROM route_stops WHERE route_id = ? AND stop_order IN (?, ?)"
                    );
                    psTimes.setInt(1, routeId);
                    psTimes.setInt(2, sourceOrder);
                    psTimes.setInt(3, destOrder);

                    ResultSet rsTimes = psTimes.executeQuery();
                    while (rsTimes.next()) {
                        int order = rsTimes.getInt("stop_order");
                        Time t = rsTimes.getTime("stop_time");
                        String formattedTime = (t != null) ? t.toString().substring(0,5) : "N/A"; // HH:mm

                        if (order == sourceOrder) {
                            departureTime = formattedTime;
                        } else if (order == destOrder) {
                            arrivalTime = formattedTime;
                        }
                    }
                    rsTimes.close();
                    psTimes.close();
                }
%>

                <div class="bus-card">
                    <div class="bus-info">
                        <h3>Bus ID: <%= busId %></h3>
                        <p>🗺️ Route: <%= routeName %> (ID: <%= routeId %>)</p>
                        <p>📅 Travel Date: <%= travelDate %></p>
                    </div>
                    <div class="bus-details">
                        <p>🛣️ From: <strong><%= source %></strong> ➡️ <strong><%= destination %></strong></p>
                        <p>🕒 Departure: <strong><%= departureTime %></strong> | Arrival: <strong><%= arrivalTime %></strong></p>
                        <p>💰 Total Fare: ₹<%= totalFare %></p>
                        <a href="select_seat.jsp?bus_id=<%= busId %>&assigned_route_id=<%= assignedRouteId %>&travel_date=<%= travelDate %>&source=<%= source %>&destination=<%= destination %>" class="book-now">Book Now</a>
                    </div>
                </div>

<%
            } // end while

            if (!found) {
%>
                <p class="error">No buses found for the selected route and date.</p>
<%
            }

        } catch (Exception e) {
            e.printStackTrace();
%>
            <p class="error">Error occurred while searching for buses. Please try again later.</p>
<%
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception e) {}
            if (ps != null) try { ps.close(); } catch (Exception e) {}
            if (con != null) try { con.close(); } catch (Exception e) {}
        }

    } // end if input validation
%>

</body>
</html>
