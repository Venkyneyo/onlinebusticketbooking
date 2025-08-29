<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Admin Update Seats</title>
    <style>
        /* Simple styling */
        body { font-family: Arial; background: #f7f9fc; padding: 30px; }
        .container { max-width: 600px; margin: auto; background: #fff; padding: 20px; border-radius: 5px; box-shadow: 0 0 8px #ccc; }
        label { display: block; margin-top: 15px; font-weight: bold; }
        select, input[type=text] { width: 100%; padding: 8px; margin-top: 6px; border: 1px solid #ccc; border-radius: 4px; }
        button { margin-top: 20px; padding: 10px 20px; background: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background: #0056b3; }
        .message { margin-top: 15px; padding: 10px; border-radius: 4px; }
        .success { background: #d4edda; color: #155724; }
        .error { background: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
<div class="container">
    <h2>Admin Update Seats</h2>
    <form method="post" action="UpdateSeat">
        <label for="bus_id">Select Bus ID:</label>
        <select id="bus_id" name="bus_id" required>
            <option value="">-- Select Bus --</option>
            <%
                Connection con = null;
                PreparedStatement pst = null;
                ResultSet rs = null;
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bus", "root", "");
                    pst = con.prepareStatement("SELECT DISTINCT bus_id FROM assigned_routes");
                    rs = pst.executeQuery();
                    while (rs.next()) {
                        String busId = rs.getString("bus_id");
            %>
                        <option value="<%= busId %>"><%= busId %></option>
            <%
                    }
                } catch (Exception e) {
                    out.println("<option disabled>Error loading buses</option>");
                } finally {
                    if (rs != null) try { rs.close(); } catch (Exception e) {}
                    if (pst != null) try { pst.close(); } catch (Exception e) {}
                    if (con != null) try { con.close(); } catch (Exception e) {}
                }
            %>
        </select>

        <label for="seat_number">Seat Number to Update:</label>
        <input type="text" id="seat_number" name="seat_number" placeholder="Enter seat number" required/>

        <label for="status">New Status:</label>
        <select id="status" name="status" required>
            <option value="Available">Available</option>
            <option value="Booked">Booked</option>
            <option value="Blocked">Blocked</option>
        </select>

        <button type="submit">Update Seat</button>
    </form>

    <%
        String message = (String) request.getAttribute("message");
        String messageType = (String) request.getAttribute("messageType");
        if (message != null) {
    %>
        <div class="message <%= "success".equals(messageType) ? "success" : "error" %>">
            <%= message %>
        </div>
    <%
        }
    %>
</div>
</body>
</html>
