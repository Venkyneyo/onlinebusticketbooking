<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String bookingId = request.getParameter("booking_id");
    String amount = request.getParameter("amount");
    String busId = request.getParameter("bus_id");
    String travelDate = request.getParameter("travel_date");
    String source = request.getParameter("source");
    String destination = request.getParameter("destination");

    if (bookingId == null || amount == null) {
        out.println("<h3 style='color:red;'>Booking ID and Amount are required!</h3>");
        return;
    }
%>
<html>
<head>
    <title>Payment Simulation</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 40px; background: #f5f5f5; }
        .container { background: white; max-width: 400px; margin: auto; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1);}
        h2 { text-align: center; color: #333; }
        .info { margin-bottom: 20px; font-size: 16px; }
        button { width: 100%; padding: 12px; background: #007bff; color: white; font-size: 16px; border: none; border-radius: 5px; cursor: pointer; }
        button:hover { background: #0056b3; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Payment Summary</h2>
        <div class="info">
            <p><strong>Booking ID:</strong> <%= bookingId %></p>
            <p><strong>Bus ID:</strong> <%= busId != null ? busId : "N/A" %></p>
            <p><strong>Travel Date:</strong> <%= travelDate != null ? travelDate : "N/A" %></p>
            <p><strong>From:</strong> <%= source != null ? source : "N/A" %></p>
            <p><strong>To:</strong> <%= destination != null ? destination : "N/A" %></p>
            <p><strong>Amount:</strong> ₹<%= amount %></p>
        </div>

        <form action="PaymentServlet" method="post">
            <input type="hidden" name="booking_id" value="<%= bookingId %>"/>
            <input type="hidden" name="amount" value="<%= amount %>"/>
            <button type="submit">Pay Now (Simulated)</button>
        </form>
    </div>
</body>
</html>
