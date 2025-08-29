<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <title>Booking Confirmation</title>
<style>
/* CSS remains unchanged */
@import url('https://fonts.googleapis.com/css2?family=Roboto+Mono:wght@400;600&display=swap');
body {
    font-family: 'Roboto Mono', monospace;
    background-color: #f2f2f2;
    padding: 40px 0;
    margin: 0;
}
.ticket-container {
    max-width: 850px;
    margin: auto;
    background-color: #fff;
    border: 1px solid #ccc;
    padding: 25px 30px;
    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}
.ticket-header {
    display: flex;
    justify-content: space-between;
    border-bottom: 2px dashed #999;
    padding-bottom: 12px;
    margin-bottom: 20px;
}
.ticket-header h2 {
    font-size: 20px;
    margin: 0;
    color: #333;
    text-transform: uppercase;
    letter-spacing: 1px;
}
.ticket-header .logo {
    font-size: 16px;
    color: #666;
}
.ticket-details {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px 30px;
    font-size: 14px;
    margin-bottom: 20px;
}
.ticket-details p {
    margin: 0;
    padding: 5px 0;
    border-bottom: 1px dotted #ccc;
}
.ticket-details p strong {
    display: inline-block;
    width: 140px;
    color: #333;
}
.passenger-section {
    margin-top: 20px;
}
.passenger-section h3 {
    font-size: 16px;
    border-bottom: 1px solid #aaa;
    padding-bottom: 6px;
    margin-bottom: 15px;
    color: #222;
}
.passenger-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 14px;
}
.passenger-table th,
.passenger-table td {
    padding: 10px 12px;
    border: 1px solid #ccc;
    text-align: center;
}
.passenger-table th {
    background-color: #f0f0f0;
    text-transform: uppercase;
    font-size: 13px;
    color: #333;
}
.passenger-table td {
    background-color: #fff;
}
.actions button {
    padding: 10px 20px;
    font-weight: bold;
    border: none;
    margin: 8px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}
.actions form[action="search_bus.jsp"] button {
    background-color: #004080;
    color: white;
}
.actions form[action="search_bus.jsp"] button:hover {
    background-color: #002a5c;
}
.actions form[action="cancel_ticket.jsp"] button {
    background-color: #d9534f;
    color: white;
}
.actions form[action="cancel_ticket.jsp"] button:hover {
    background-color: #c9302c;
}
.actions button[onclick*="window.print"] {
    background-color: #5cb85c;
    color: white;
}
.actions button[onclick*="window.print"]:hover {
    background-color: #449d44;
}
</style>
</head>
<body>
<div class="ticket-container">
    <div class="ticket-header">
        <h2>Bus Ticket Confirmation</h2>
        <div class="logo">Bus</div>
    </div>

    <div class="ticket-details">
        
        <p><strong>Booking PNR:</strong> ${booking_ref}</p>
        <p><strong>Booking ID:</strong> ${booking_id}</p>
        <p><strong>Bus No:</strong> ${bus_id}</p>
        <p><strong>From:</strong> ${source}</p>
        <p><strong>To:</strong> ${destination}</p>
        <p><strong>Travel Date:</strong> ${travel_date}</p>
        <p><strong>Fare per Passenger:</strong> ₹${fare_per_seat}</p>
        <p><strong>Total Fare:</strong> ₹${total_fare}</p>
        <p><strong>Status:</strong> Confirmed</p>
        
    </div>

    <div class="passenger-section">
        <h3>Passenger Details</h3>
        <table class="passenger-table">
            <tr>
                <th>Seat No</th>
                <th>Name</th>
                <th>Age</th>
                <th>Gender</th>
            </tr>
            <c:forEach var="i" begin="0" end="${fn:length(names)-1}">
                <tr>
                    <td>${seats[i]}</td>
                    <td>${names[i]}</td>
                    <td>${ages[i]}</td>
                    <td>${genders[i]}</td>
                </tr>
            </c:forEach>
        </table>
    </div>

    <div class="actions">
        <form action="search_bus.jsp" style="display:inline;">
            <button>Book Another</button>
        </form>
        <form action="cancel_ticket.jsp" style="display:inline;">
            <input type="hidden" name="booking_id" value="${booking_id}" />
            <button>Cancel Ticket</button>
        </form>
        <button onclick="window.print()">Print</button>
    </div>
</div>
</body>
</html>
