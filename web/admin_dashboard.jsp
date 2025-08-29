<%@ page import="java.sql.*, java.util.*, java.time.*, java.time.format.DateTimeFormatter" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="database.Dbconfig" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.min.js"></script>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body style="background-color:#f0f2f5;">
<div class="container mt-4">
    <h2 class="text-center mb-4">Admin Dashboard</h2>

    <!-- Navigation Buttons -->
    <!-- Navigation Header -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">Admin Dashboard</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar" aria-controls="adminNavbar" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="adminNavbar">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link" href="admin_bus_register.jsp">Add Bus</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="add_route.jsp">Add Route</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="assign_route.jsp">Assign Route</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="viewBus_route.jsp">View Buses</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="admin_passenger_list.jsp">View Tickets</a>
                </li>
                <li class="nav-item">
                    <form action="AdminLogout" method="post" class="d-inline">
                        <button class="btn btn-danger btn-sm ms-3" type="submit">Logout</button>
                    </form>
                </li>
            </ul>
        </div>
    </div>
</nav>



    <%
        // Initialize counts
        int busCount = 0, routeCount = 0, bookingCount = 0;

        // Booking summary variables
        int bookingsToday = 0, bookingsYesterday = 0;
        int bookingsThisWeek = 0, bookingsPrevWeek = 0;
        int bookingsThisMonth = 0, bookingsPrevMonth = 0;

        // Revenue variables
        double revenueToday = 0, revenuePrevDay = 0;
        double revenueThisWeek = 0, revenuePrevWeek = 0;
        double revenueThisMonth = 0, revenuePrevMonth = 0;

        // Bus Utilization
        int busesRunningToday = 0, busesRunningThisWeek = 0, busesRunningThisMonth = 0;

        // Occupancy data
        int totalSeatsAvailableToday = 0, totalSeatsBookedToday = 0;
        int totalSeatsAvailableThisWeek = 0, totalSeatsBookedThisWeek = 0;
        int totalSeatsAvailableThisMonth = 0, totalSeatsBookedThisMonth = 0;

        try {
            Connection con = new Dbconfig().getconnection();
            Statement stmt = con.createStatement();

            // Basic counts
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM buses");
            if (rs.next()) busCount = rs.getInt(1);

            rs = stmt.executeQuery("SELECT COUNT(DISTINCT route_id) FROM route_stops");
            if (rs.next()) routeCount = rs.getInt(1);

            rs = stmt.executeQuery("SELECT COUNT(*) FROM bookings");
            if (rs.next()) bookingCount = rs.getInt(1);

            // Date variables for queries
            LocalDate today = LocalDate.now();
            LocalDate yesterday = today.minusDays(1);
            LocalDate weekStart = today.with(DayOfWeek.MONDAY);
            LocalDate prevWeekStart = weekStart.minusWeeks(1);
            LocalDate prevWeekEnd = weekStart.minusDays(1);
            LocalDate monthStart = today.withDayOfMonth(1);
            LocalDate prevMonthStart = monthStart.minusMonths(1);
            LocalDate prevMonthEnd = monthStart.minusDays(1);

            DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy-MM-dd");

            // Bookings Today
            String sqlBookings = "SELECT COUNT(*) FROM bookings WHERE travel_date = ?";
            PreparedStatement ps = con.prepareStatement(sqlBookings);
            ps.setString(1, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) bookingsToday = rs.getInt(1);
            rs.close();
            ps.close();

            // Bookings Yesterday
            ps = con.prepareStatement(sqlBookings);
            ps.setString(1, dtf.format(yesterday));
            rs = ps.executeQuery();
            if (rs.next()) bookingsYesterday = rs.getInt(1);
            rs.close();
            ps.close();

            // Bookings This Week
            sqlBookings = "SELECT COUNT(*) FROM bookings WHERE travel_date BETWEEN ? AND ?";
            ps = con.prepareStatement(sqlBookings);
            ps.setString(1, dtf.format(weekStart));
            ps.setString(2, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) bookingsThisWeek = rs.getInt(1);
            rs.close();
            ps.close();

            // Bookings Previous Week
            ps = con.prepareStatement(sqlBookings);
            ps.setString(1, dtf.format(prevWeekStart));
            ps.setString(2, dtf.format(prevWeekEnd));
            rs = ps.executeQuery();
            if (rs.next()) bookingsPrevWeek = rs.getInt(1);
            rs.close();
            ps.close();

            // Bookings This Month
            ps = con.prepareStatement(sqlBookings);
            ps.setString(1, dtf.format(monthStart));
            ps.setString(2, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) bookingsThisMonth = rs.getInt(1);
            rs.close();
            ps.close();

            // Bookings Previous Month
            ps = con.prepareStatement(sqlBookings);
            ps.setString(1, dtf.format(prevMonthStart));
            ps.setString(2, dtf.format(prevMonthEnd));
            rs = ps.executeQuery();
            if (rs.next()) bookingsPrevMonth = rs.getInt(1);
            rs.close();
            ps.close();

            // Revenue Today
            String sqlRevenue = "SELECT IFNULL(SUM(fare),0) FROM bookings WHERE travel_date = ?";
            ps = con.prepareStatement(sqlRevenue);
            ps.setString(1, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) revenueToday = rs.getDouble(1);
            rs.close();
            ps.close();

            // Revenue Previous Day
            ps = con.prepareStatement(sqlRevenue);
            ps.setString(1, dtf.format(yesterday));
            rs = ps.executeQuery();
            if (rs.next()) revenuePrevDay = rs.getDouble(1);
            rs.close();
            ps.close();

            // Revenue This Week
            sqlRevenue = "SELECT IFNULL(SUM(fare),0) FROM bookings WHERE travel_date BETWEEN ? AND ?";
            ps = con.prepareStatement(sqlRevenue);
            ps.setString(1, dtf.format(weekStart));
            ps.setString(2, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) revenueThisWeek = rs.getDouble(1);
            rs.close();
            ps.close();

            // Revenue Previous Week
            ps = con.prepareStatement(sqlRevenue);
            ps.setString(1, dtf.format(prevWeekStart));
            ps.setString(2, dtf.format(prevWeekEnd));
            rs = ps.executeQuery();
            if (rs.next()) revenuePrevWeek = rs.getDouble(1);
            rs.close();
            ps.close();

            // Revenue This Month
            ps = con.prepareStatement(sqlRevenue);
            ps.setString(1, dtf.format(monthStart));
            ps.setString(2, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) revenueThisMonth = rs.getDouble(1);
            rs.close();
            ps.close();

            // Revenue Previous Month
            ps = con.prepareStatement(sqlRevenue);
            ps.setString(1, dtf.format(prevMonthStart));
            ps.setString(2, dtf.format(prevMonthEnd));
            rs = ps.executeQuery();
            if (rs.next()) revenuePrevMonth = rs.getDouble(1);
            rs.close();
            ps.close();

            // Bus utilization: number of buses running today, week, month
            // Assuming "buses running" = distinct bus_ids in bookings per period
            String sqlBusesRunning = "SELECT COUNT(DISTINCT bus_id) FROM bookingss WHERE travel_date BETWEEN ? AND ?";
            ps = con.prepareStatement(sqlBusesRunning);

            // Today
            ps.setString(1, dtf.format(today));
            ps.setString(2, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) busesRunningToday = rs.getInt(1);
            rs.close();

            // This week
            ps.setString(1, dtf.format(weekStart));
            ps.setString(2, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) busesRunningThisWeek = rs.getInt(1);
            rs.close();

            // This month
            ps.setString(1, dtf.format(monthStart));
            ps.setString(2, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) busesRunningThisMonth = rs.getInt(1);
            rs.close();
            ps.close();

            // Occupancy: seats booked vs available seats
            // Assuming bookings table has seats_booked and buses has total_seats

            // For today:
            String sqlOccupancy = "SELECT IFNULL(SUM(bo.seats_booked),0) AS seats_booked, IFNULL(SUM(b.total_seats),0) AS seats_available " +
                    "FROM bookings bo JOIN buses b ON bo.bus_id = b.bus_id WHERE bo.travel_date = ?";
            ps = con.prepareStatement(sqlOccupancy);
            ps.setString(1, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) {
                totalSeatsBookedToday = rs.getInt("seats_booked");
                totalSeatsAvailableToday = rs.getInt("seats_available");
            }
            rs.close();
            ps.close();

            // For this week:
            ps = con.prepareStatement(sqlOccupancy.replace("bo.travel_date = ?", "bo.travel_date BETWEEN ? AND ?"));
            ps.setString(1, dtf.format(weekStart));
            ps.setString(2, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) {
                totalSeatsBookedThisWeek = rs.getInt("seats_booked");
                totalSeatsAvailableThisWeek = rs.getInt("seats_available");
            }
            rs.close();
            ps.close();

            // For this month:
            ps = con.prepareStatement(sqlOccupancy.replace("bo.travel_date = ?", "bo.travel_date BETWEEN ? AND ?"));
            ps.setString(1, dtf.format(monthStart));
            ps.setString(2, dtf.format(today));
            rs = ps.executeQuery();
            if (rs.next()) {
                totalSeatsBookedThisMonth = rs.getInt("seats_booked");
                totalSeatsAvailableThisMonth = rs.getInt("seats_available");
            }
            rs.close();
            ps.close();

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Compute occupancy rates safely
        double occupancyToday = (totalSeatsAvailableToday > 0) ? (100.0 * totalSeatsBookedToday / totalSeatsAvailableToday) : 0;
        double occupancyThisWeek = (totalSeatsAvailableThisWeek > 0) ? (100.0 * totalSeatsBookedThisWeek / totalSeatsAvailableThisWeek) : 0;
        double occupancyThisMonth = (totalSeatsAvailableThisMonth > 0) ? (100.0 * totalSeatsBookedThisMonth / totalSeatsAvailableThisMonth) : 0;
    %>

    <!-- Summary Cards -->
    <div class="row mb-4">
        <div class="col-md-4">
            <div class="card border-primary shadow-sm mb-3">
                <div class="card-body">
                    <h5 class="card-title">Total Buses</h5>
                    <p class="card-text display-4"><%= busCount %></p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-success shadow-sm mb-3">
                <div class="card-body">
                    <h5 class="card-title">Total Routes</h5>
                    <p class="card-text display-4"><%= routeCount %></p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-warning shadow-sm mb-3">
                <div class="card-body">
                    <h5 class="card-title">Total Bookings</h5>
                    <p class="card-text display-4"><%= bookingCount %></p>
                </div>
            </div>
        </div>
    </div>

    <!-- Booking Summary -->
    <div class="row mb-4">
        <div class="col-md-4">
            <div class="card border-info shadow-sm mb-3">
                <div class="card-body">
                    <h5 class="card-title">Bookings Today</h5>
                    <p class="card-text display-5"><%= bookingsToday %></p>
                    <small class="text-muted">Yesterday: <%= bookingsYesterday %></small>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-info shadow-sm mb-3">
                <div class="card-body">
                    <h5 class="card-title">Bookings This Week</h5>
                    <p class="card-text display-5"><%= bookingsThisWeek %></p>
                    <small class="text-muted">Previous Week: <%= bookingsPrevWeek %></small>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-info shadow-sm mb-3">
                <div class="card-body">
                    <h5 class="card-title">Bookings This Month</h5>
                    <p class="card-text display-5"><%= bookingsThisMonth %></p>
                    <small class="text-muted">Previous Month: <%= bookingsPrevMonth %></small>
                </div>
            </div>
        </div>
    </div>

    <!-- Revenue Summary -->
    <div class="row mb-4">
        <div class="col-md-4">
            <div class="card border-danger shadow-sm mb-3">
                <div class="card-body">
                    <h5 class="card-title">Revenue Today</h5>
                    <p class="card-text display-5">&#8377; <%= String.format("%.2f", revenueToday) %></p>
                    <small class="text-muted">Previous Day: &#8377; <%= String.format("%.2f", revenuePrevDay) %></small>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-danger shadow-sm mb-3">
                <div class="card-body">
                    <h5 class="card-title">Revenue This Week</h5>
                    <p class="card-text display-5">&#8377; <%= String.format("%.2f", revenueThisWeek) %></p>
                    <small class="text-muted">Previous Week: &#8377; <%= String.format("%.2f", revenuePrevWeek) %></small>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-danger shadow-sm mb-3">
                <div class="card-body">
                    <h5 class="card-title">Revenue This Month</h5>
                    <p class="card-text display-5">&#8377; <%= String.format("%.2f", revenueThisMonth) %></p>
                    <small class="text-muted">Previous Month: &#8377; <%= String.format("%.2f", revenuePrevMonth) %></small>
                </div>
            </div>
        </div>
    </div>

    <!-- Bus Utilization -->
    

    

    <!-- Date Filter for Chart -->
    <form method="post" class="row g-3 mb-5 justify-content-center">
        <div class="col-auto">
            <label for="fromDate" class="col-form-label">From Date:</label>
        </div>
        <div class="col-auto">
            <input type="date" id="fromDate" name="fromDate" class="form-control" value="<%= request.getParameter("fromDate") != null ? request.getParameter("fromDate") : "" %>" required>
        </div>
        <div class="col-auto">
            <label for="toDate" class="col-form-label">To Date:</label>
        </div>
        <div class="col-auto">
            <input type="date" id="toDate" name="toDate" class="form-control" value="<%= request.getParameter("toDate") != null ? request.getParameter("toDate") : "" %>" required>
        </div>
        <div class="col-auto">
            <button type="submit" class="btn btn-primary">Filter</button>
        </div>
    </form>

    <%
        // Prepare data for booking chart based on selected dates
        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");
        Map<String, Integer> bookingData = new LinkedHashMap<String, Integer>();

        if (fromDate != null && toDate != null && !fromDate.isEmpty() && !toDate.isEmpty()) {
            try {
                Connection con = new Dbconfig().getconnection();
                String sqlChart = "SELECT travel_date, COUNT(*) AS count FROM bookings WHERE travel_date BETWEEN ? AND ? GROUP BY travel_date ORDER BY travel_date";
                PreparedStatement ps = con.prepareStatement(sqlChart);
                ps.setString(1, fromDate);
                ps.setString(2, toDate);
                ResultSet rsChart = ps.executeQuery();

                while (rsChart.next()) {
                    bookingData.put(rsChart.getString("travel_date"), rsChart.getInt("count"));
                }

                rsChart.close();
                ps.close();
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    %>

    <canvas id="bookingChart" height="100"></canvas>

    <script>
        const ctx = document.getElementById('bookingChart').getContext('2d');
        const bookingChart = new Chart(ctx, {
            type: 'bar',
            data: {
                labels: [<%
                    for (Iterator<String> it = bookingData.keySet().iterator(); it.hasNext();) {
                        String date = it.next();
                        out.print("'" + date + "'");
                        if (it.hasNext()) out.print(", ");
                    }
                %>],
                datasets: [{
                    label: 'Bookings',
                    data: [<%
                        for (Iterator<Integer> it = bookingData.values().iterator(); it.hasNext();) {
                            int count = it.next();
                            out.print(count);
                            if (it.hasNext()) out.print(", ");
                        }
                    %>],
                    backgroundColor: 'rgba(54, 162, 235, 0.7)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                scales: {
                    y: { beginAtZero: true }
                }
            }
        });
    </script>

</div>
</body>
</html>
