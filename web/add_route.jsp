<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Route</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f7f9fc;
            margin: 0;
            padding: 40px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        form {
            background-color: #ffffff;
            padding: 30px;
            margin: 0 auto;
            max-width: 800px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #444;
        }

        input[type="text"],
        input[type="number"],
        input[type="time"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            transition: border 0.3s;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        input[type="time"]:focus {
            border-color: #007bff;
            outline: none;
        }

        .stop-row {
            display: flex;
            gap: 10px;
            align-items: center;
            margin-bottom: 15px;
        }

        .stop-row input {
            flex: 1;
        }

        .stop-row .remove-btn {
            background-color: #dc3545;
            color: #fff;
            border: none;
            padding: 8px 12px;
            border-radius: 6px;
            cursor: pointer;
        }

        .stop-row .remove-btn:hover {
            background-color: #c82333;
        }

        .btn {
            padding: 12px 24px;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .btn-primary {
            background-color: #007bff;
            color: #fff;
        }

        .btn-primary:hover {
            background-color: #0056b3;
        }

        .btn-add {
            background-color: #28a745;
            color: #fff;
            margin-top: 10px;
        }

        .btn-add:hover {
            background-color: #218838;
        }

    </style>
    <script>
        function addStopRow() {
            const row = document.createElement('div');
            row.className = 'stop-row';
            row.innerHTML = `
                <input type="text" name="stop_names" placeholder="Stop Name" required>
                <input type="number" name="fares" placeholder="Fare to next stop">
                <input type="time" name="stop_times" required>
                <button type="button" class="remove-btn" onclick="this.parentElement.remove()">Remove</button>
            `;
            document.getElementById('stops-container').appendChild(row);
        }
    </script>
</head>
<body>
    <h2>Add New Bus Route</h2>
    <form method="post" action="AddRoute">
        <label>Route Name:</label>
        <input type="text" name="route_name" required>

        <div id="stops-container">
            <div class="stop-row">
                <input type="text" name="stop_names" placeholder="Stop Name" required>
                <input type="number" name="fares" placeholder="Fare to next stop">
                <input type="time" name="stop_times" required>
                <button type="button" class="remove-btn" onclick="this.parentElement.remove()">Remove</button>
            </div>
            <div class="stop-row">
                <input type="text" name="stop_names" placeholder="Stop Name" required>
                <input type="number" name="fares" placeholder="Fare to next stop">
                <input type="time" name="stop_times" required>
                <button type="button" class="remove-btn" onclick="this.parentElement.remove()">Remove</button>
            </div>
        </div>

        <button type="button" class="btn btn-add" onclick="addStopRow()">+ Add Stop</button><br><br>
        <button type="submit" class="btn btn-primary">Submit Route</button>
    </form>
</body>
</html>
