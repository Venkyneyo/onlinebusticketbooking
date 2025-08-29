<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Payment Gateway</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            padding: 40px;
        }
        .container {
            background: white;
            max-width: 600px;
            margin: auto;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        .info {
            margin-bottom: 25px;
        }
        .info p {
            margin: 5px 0;
        }
        label {
            font-weight: bold;
        }
        select, input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
        }
        input[type="submit"] {
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<%
    String bookingId = request.getParameter("booking_id");
    String busId = request.getParameter("bus_id");
    String travelDate = request.getParameter("travel_date");
    String totalFare = request.getParameter("total_fare");
%>

<div class="container">
    <h2>Choose Payment Method</h2>
    
    <div class="info">
        <p><strong>Booking ID:</strong> <%= bookingId %></p>
        <p><strong>Bus ID:</strong> <%= busId %></p>
        <p><strong>Travel Date:</strong> <%= travelDate %></p>
        <p><strong>Total Fare:</strong> ₹<%= totalFare %></p>
    </div>

    <form action="ConfirmPayment" method="post">
    <input type="hidden" name="booking_id" value="<%= bookingId %>" />
    <input type="hidden" name="bus_id" value="<%= busId %>" />
    <input type="hidden" name="travel_date" value="<%= travelDate %>" />

    <label for="payment_mode">Select Payment Mode:</label>
    <select name="payment_mode" id="payment_mode" required>
        <option value="">-- Choose --</option>
        <option value="Card">Credit/Debit Card</option>
        <option value="UPI">UPI</option>
        <option value="QR">QR Scanner</option>
    </select>

    <input type="submit" value="Proceed to Pay">
</form>

</div>

</body>
</html>
