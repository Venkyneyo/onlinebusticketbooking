<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Passenger Details - Accordion Style</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 40px 20px;
        }
        h2 {
            text-align: center;
            color: #003366;
            margin-bottom: 30px;
        }
        .accordion {
            max-width: 700px;
            margin: auto;
        }
        .accordion-item {
            background: #ffffff;
            border-radius: 6px;
            margin-bottom: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        .accordion-header {
            padding: 6px 10px;
            cursor: pointer;
            background: #1976d2;
            color: white;
            font-weight: bold;
            font-size: 12px;
            line-height: 1.3;
            width: 200px;
            margin: auto;
            border-radius: 4px;
            text-align: center;
        }
        .accordion-content {
            display: none;
            padding: 15px;
            background: #f9f9f9;
        }
        .accordion-content input,
        .accordion-content select {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            border-radius: 4px;
            border: 1px solid #ccc;
            background: #fff;
            font-size: 13px;
        }
        button[type="submit"] {
            margin-top: 20px;
            width: 160px;
            padding: 6px;
            border: none;
            background: linear-gradient(to right, #1976d2, #42a5f5);
            color: #fff;
            font-size: 12px;
            font-weight: bold;
            border-radius: 4px;
            cursor: pointer;
            display: block;
            margin-left: auto;
            margin-right: auto;
            transition: background 0.3s ease;
        }
        button[type="submit"]:hover {
            background: linear-gradient(to right, #115293, #1976d2);
        }
    </style>
</head>
<body>

<h2>Passenger Details - Accordion View</h2>

<%
    String[] seats = request.getParameterValues("seats");
    String busId = request.getParameter("bus_id");
    String tdate = request.getParameter("travel_date");
    String src = request.getParameter("source");
    String dest = request.getParameter("destination");

    if (seats == null || seats.length == 0) {
%>
    <h3 style="color:red; text-align:center;">No seats selected. Please go back and select seats.</h3>
<%
    } else {
        StringBuilder jsArray = new StringBuilder();
        for (int i = 0; i < seats.length; i++) {
            jsArray.append("\"").append(seats[i]).append("\"");
            if (i < seats.length - 1) jsArray.append(", ");
        }
%>

<form action="ConfirmBooking" method="post" onsubmit="return validateForm();">
    <input type="hidden" name="bus_id" value="<%= busId %>">
    <input type="hidden" name="travel_date" value="<%= tdate %>">
    <input type="hidden" name="source" value="<%= src %>">
    <input type="hidden" name="destination" value="<%= dest %>">
    <input type="hidden" name="seat_count" value="<%= seats.length %>">

    <div class="accordion">
    <% for (int i = 0; i < seats.length; i++) { %>
        <div class="accordion-item">
            <div class="accordion-header" onclick="toggleAccordion(<%= i %>)">
                Seat <%= seats[i] %> - Click to enter details
            </div>
            <div class="accordion-content" id="content<%= i %>">
                <input type="hidden" name="seats" value="<%= seats[i] %>">

                <label for="passenger_name_<%= i %>">Passenger Name:</label>
                <input type="text" id="passenger_name_<%= i %>" name="passenger_name_<%= i %>">

                <label for="age_<%= i %>">Age:</label>
                <input type="number" id="age_<%= i %>" name="age_<%= i %>" min="1" max="100">

                <label for="gender_<%= i %>">Gender:</label>
                <select id="gender_<%= i %>" name="gender_<%= i %>">
                    <option value="">--Select--</option>
                    <option>Male</option>
                    <option>Female</option>
                    <option>Other</option>
                </select>
            </div>
        </div>
    <% } %>
    </div>

    <button type="submit">Confirm Booking</button>
</form>

<script>
    const seatNumbers = [<%= jsArray.toString() %>];

    function toggleAccordion(index) {
        const content = document.getElementById('content' + index);
        const isVisible = content.style.display === 'block';
        document.querySelectorAll('.accordion-content').forEach(c => c.style.display = 'none');
        if (!isVisible) {
            content.style.display = 'block';
        }
    }

    function validateForm() {
        const totalSeats = seatNumbers.length;
        let missingSeats = [];
        let firstMissingIndex = -1;

        for (let i = 0; i < totalSeats; i++) {
            const name = document.getElementById("passenger_name_" + i).value.trim();
            const age = document.getElementById("age_" + i).value.trim();
            const gender = document.getElementById("gender_" + i).value;

            if (name === "" || age === "" || gender === "") {
                missingSeats.push(seatNumbers[i]);
                if (firstMissingIndex === -1) {
                    firstMissingIndex = i;
                }
            }
        }

        if (missingSeats.length > 0) {
            alert("Please enter all details for the following seat(s): " + missingSeats.join(", "));
            toggleAccordion(firstMissingIndex);
            return false;
        }

        return true;
    }
</script>

<% } %>

</body>
</html>
