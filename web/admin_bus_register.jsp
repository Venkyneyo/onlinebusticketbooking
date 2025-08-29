<%-- 
    Document   : admin_bus_register
    Created on : 8 Jul, 2025, 11:08:54 AM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register Bus</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(120deg, #e0eafc, #cfdef3);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        h2 {
            text-align: center;
            color: #003366;
            margin-bottom: 20px;
            font-size: 26px;
        }

        form {
            background: #ffffffcc;
            backdrop-filter: blur(10px);
            padding: 40px 30px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            max-width: 500px;
            width: 100%;
            margin: 40px 20px;
        }

        label {
            font-weight: 600;
            color: #003366;
            margin-top: 16px;
            display: block;
        }

        input[type="text"],
        input[type="number"],
        select {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
            transition: border 0.3s ease;
        }

        input:focus, select:focus {
            border-color: #007bff;
            outline: none;
        }

        button {
            margin-top: 25px;
            width: 100%;
            padding: 14px;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            background: linear-gradient(to right, #007bff, #00c6ff);
            color: white;
            transition: 0.3s ease;
        }

        button:hover {
            background: linear-gradient(to right, #0056b3, #0099cc);
        }

        @media (max-width: 600px) {
            form {
                padding: 25px 20px;
            }

            h2 {
                font-size: 22px;
            }
        }
    </style>
</head>
<body>
    <form action="BusRegister" method="post">
        <h2>Register Bus</h2>

        <label for="bus_id">Bus ID</label>
        <input type="text" name="bus_id" id="bus_id" required>

        <label for="bus_name">Bus Name</label>
        <input type="text" name="bus_name" id="bus_name" required>

        <label for="bus_type">Bus Type</label>
        <select name="bus_type" id="bus_type" required>
            <option value="">-- Select Type --</option>
            <option value="AC">AC</option>
            <option value="Non-AC">Non-AC</option>
            <option value="Sleeper">Sleeper</option>
            <option value="Seater">Seater</option>
        </select>

        <label for="total_seats">Total Seats</label>
        <input type="number" name="total_seats" id="total_seats" min="1" required>

        <button type="submit">Register Bus</button>
    </form>
</body>
</html>
