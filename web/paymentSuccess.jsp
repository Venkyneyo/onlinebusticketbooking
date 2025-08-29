<%@ page import="java.sql.*, javax.sql.*, javax.naming.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String bookingIdParam = request.getParameter("booking_id");
    String paymentId = request.getParameter("payment_id");
    String message = "";
    boolean success = false;

    if (bookingIdParam == null || paymentId == null) {
        message = "Invalid payment confirmation parameters.";
    } else {
        int bookingId = 0;
        try {
            bookingId = Integer.parseInt(bookingIdParam);

            // Get DB connection (update according to your setup)
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/yourdb", "youruser", "yourpassword");

            // Update booking status to Paid and save payment_id
            String sql = "UPDATE bookings SET status = ?, payment_id = ? WHERE booking_id = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, "Paid");
            pst.setString(2, paymentId);
            pst.setInt(3, bookingId);

            int rowsUpdated = pst.executeUpdate();

            if (rowsUpdated > 0) {
                message = "Payment successful! Your booking is confirmed.";
                success = true;
            } else {
                message = "Booking not found or already updated.";
            }

            pst.close();
            con.close();

        } catch (Exception e) {
            message = "Error updating payment status: " + e.getMessage();
        }
    }
%>
<html>
<head>
    <title>Payment Confirmation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7f8;
            margin: 0;
            padding: 40px 0;
            display: flex;
            justify-content: center;
        }
        .container {
            background: white;
            max-width: 450px;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.2);
            text-align: center;
        }
        .success {
            color: #28a745;
            font-size: 22px;
            margin-bottom: 15px;
        }
        .error {
            color: #dc3545;
            font-size: 18px;
            margin-bottom: 15px;
        }
        .details {
            font-size: 14px;
            color: #555;
            margin-bottom: 25px;
        }
        a.button {
            background-color: #007bff;
            color: white;
            text-decoration: none;
            padding: 12px 20px;
            border-radius: 5px;
            font-weight: bold;
        }
        a.button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <h2>Payment Successful!</h2>
    <p>Booking ID: ${booking_id}</p>
    <p>Payment ID: ${payment_id}</p>
    <a href="ticket.jsp?booking_id=${booking_id}">View Ticket</a>
</body>
</html>
