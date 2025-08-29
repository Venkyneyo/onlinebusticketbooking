/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import database.Dbconfig;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author DELL
 */
public class ConfirmBooking extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

               response.setContentType("text/html");
        PrintWriter out = response.getWriter();

       String busId = request.getParameter("bus_id");
String travelDate = request.getParameter("travel_date");
String source = request.getParameter("source").trim();
String destination = request.getParameter("destination").trim();

if (source.equalsIgnoreCase(destination)) {
    out.println("<h3 style='color:red;'>Source and destination cannot be the same.</h3>");
    return;
}

String[] seats = request.getParameterValues("seats");
int seatCount = Integer.parseInt(request.getParameter("seat_count"));

String[] names = new String[seatCount];
String[] ages = new String[seatCount];
String[] genders = new String[seatCount];

for (int i = 0; i < seatCount; i++) {
    names[i] = request.getParameter("passenger_name_" + i).trim();
    ages[i] = request.getParameter("age_" + i).trim();
    genders[i] = request.getParameter("gender_" + i).trim();
}

int farePerSeat = 0;
int totalFare = 0;
int bookingId = 0;
String bookingRef = "TKT" + (100000 + new java.util.Random().nextInt(900000)); // 🔄 Generate 6-digit random reference

try (Connection con = new Dbconfig().getconnection()) {
    con.setAutoCommit(true);

    // ✅ Check bus
    PreparedStatement busCheckStmt = con.prepareStatement("SELECT bus_id FROM buses WHERE bus_id = ?");
    busCheckStmt.setString(1, busId);
    ResultSet busCheckRs = busCheckStmt.executeQuery();
    if (!busCheckRs.next()) {
        out.println("<h3 style='color:red;'>Bus ID " + busId + " not found.</h3>");
        return;
    }

    // ✅ Get route_id
    int routeId = 0;
    PreparedStatement routeStmt = con.prepareStatement("SELECT route_id FROM assigned_routes WHERE bus_id = ?");
    routeStmt.setString(1, busId);
    ResultSet routeRs = routeStmt.executeQuery();
    if (routeRs.next()) {
        routeId = routeRs.getInt("route_id");
    } else {
        out.println("<h3 style='color:red;'>Route not assigned for this bus.</h3>");
        return;
    }

    // ✅ Get stop orders
    int sourceOrder = 0, destOrder = 0;
    PreparedStatement stopStmt = con.prepareStatement("SELECT stop_name, stop_order FROM route_stops WHERE route_id = ?");
    stopStmt.setInt(1, routeId);
    ResultSet stopRs = stopStmt.executeQuery();
    while (stopRs.next()) {
        String stopName = stopRs.getString("stop_name").trim();
        int order = stopRs.getInt("stop_order");

        if (stopName.equalsIgnoreCase(source)) sourceOrder = order;
        if (stopName.equalsIgnoreCase(destination)) destOrder = order;
    }

    if (sourceOrder == 0 || destOrder == 0 || sourceOrder >= destOrder) {
        out.println("<h3 style='color:red;'>Invalid source/destination order.</h3>");
        return;
    }

    // ✅ Calculate fare
    PreparedStatement fareStmt = con.prepareStatement(
        "SELECT fare_to_next FROM route_stops WHERE route_id = ? AND stop_order >= ? AND stop_order < ?"
    );
    fareStmt.setInt(1, routeId);
    fareStmt.setInt(2, sourceOrder);
    fareStmt.setInt(3, destOrder);
    ResultSet fareRs = fareStmt.executeQuery();
    while (fareRs.next()) {
        farePerSeat += fareRs.getInt("fare_to_next");
    }

    totalFare = farePerSeat * seatCount;

    // ✅ Insert booking with booking_ref
    HttpSession session = request.getSession();
        String user=(String)session.getAttribute("userEmail"); 
    PreparedStatement bookingStmt = con.prepareStatement(
        "INSERT INTO bookingss (bus_id,user_id, route_id, source_stop, destination_stop, travel_date, total_fare, booking_ref) VALUES (?,?, ?, ?, ?, ?, ?, ?)",
        Statement.RETURN_GENERATED_KEYS
    );
    bookingStmt.setString(1, busId);
    bookingStmt.setString(2,user);
    bookingStmt.setInt(3, routeId);
    bookingStmt.setString(4, source);
    bookingStmt.setString(5, destination);
    bookingStmt.setString(6, travelDate);
    bookingStmt.setDouble(7, totalFare);
    bookingStmt.setString(8, bookingRef);
    bookingStmt.executeUpdate();

    ResultSet bookingKeys = bookingStmt.getGeneratedKeys();
    if (bookingKeys.next()) {
        bookingId = bookingKeys.getInt(1);
    } else {
        out.println("<h3 style='color:red;'>Booking ID not generated.</h3>");
        return;
    }

    // ✅ Insert passengers
    PreparedStatement passengerStmt = con.prepareStatement(
        "INSERT INTO passengers (booking_id, passenger_name, age, gender, seat_number, fare, status) VALUES (?, ?, ?, ?, ?, ?, ?)"
    );
    for (int i = 0; i < seatCount; i++) {
        passengerStmt.setInt(1, bookingId);
        passengerStmt.setString(2, names[i]);
        passengerStmt.setInt(3, Integer.parseInt(ages[i]));
        passengerStmt.setString(4, genders[i]);
        passengerStmt.setString(5, seats[i]);
        passengerStmt.setDouble(6, farePerSeat);
        passengerStmt.setString(7, "confirmed");
        passengerStmt.executeUpdate();
    }

    // ✅ Set attributes for confirmation page
    request.setAttribute("booking_id", bookingId);
    request.setAttribute("booking_ref", bookingRef); // 🔄 added
    request.setAttribute("bus_id", busId);
    request.setAttribute("travel_date", travelDate);
    request.setAttribute("source", source);
    request.setAttribute("destination", destination);
    request.setAttribute("fare_per_seat", farePerSeat);
    request.setAttribute("total_fare", totalFare);
    request.setAttribute("seats", seats);
    request.setAttribute("names", names);
    request.setAttribute("ages", ages);
    request.setAttribute("genders", genders);

    RequestDispatcher rd = request.getRequestDispatcher("confirmBooking.jsp");
    rd.forward(request, response);

} catch (Exception e) {
    out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    e.printStackTrace(out);
}

    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
