/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author DELL
 */
public class ConfirmPayment extends HttpServlet {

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
        PrintWriter out = response.getWriter();


        String booking_id = request.getParameter("booking_id");
String bus_id = request.getParameter("bus_id");
String travel_date = request.getParameter("travel_date");
String payment_mode = request.getParameter("payment_mode");

if (booking_id == null || booking_id.trim().isEmpty() ||
    bus_id == null || bus_id.trim().isEmpty() ||
    travel_date == null || travel_date.trim().isEmpty() ||
    payment_mode == null || payment_mode.trim().isEmpty()) {

    out.println("<h3 style='color:red'>Payment processing failed: Missing or incomplete data.</h3>");
    return;
}

Connection con = null;
PreparedStatement psCheckBooking = null;
PreparedStatement psUpdatePayment = null;

try {
    con = new database.Dbconfig().getconnection(); // Your DB connection

    // Check if booking exists before accepting payment
    psCheckBooking = con.prepareStatement("SELECT * FROM bookings WHERE booking_id = ?");
    psCheckBooking.setString(1, booking_id);
    ResultSet rs = psCheckBooking.executeQuery();

    if (!rs.next()) {
        out.println("<h3 style='color:red'>Invalid booking ID. Payment cannot be processed.</h3>");
        return;
    }

    // Update payment_mode in bookings table
    psUpdatePayment = con.prepareStatement(
        "UPDATE bookings SET payment_mode = ? WHERE booking_id = ?");
    psUpdatePayment.setString(1, payment_mode);
    psUpdatePayment.setString(2, booking_id);

    int rowsUpdated = psUpdatePayment.executeUpdate();
    if (rowsUpdated == 0) {
        out.println("<h3 style='color:red'>Payment processing failed: Booking not found.</h3>");
        return;
    }

    // After updating payment successfully, redirect to ticket.jsp with parameters
    response.sendRedirect("ticket.jsp?booking_id=" + booking_id 
                        + "&bus_id=" + bus_id 
                        + "&travel_date=" + travel_date);

} catch (Exception e) {
    out.println("<h3 style='color:red'>Payment processing failed: " + e.getMessage() + "</h3>");
    e.printStackTrace(out);
} finally {
    // Close resources to avoid leaks
    try { if (psCheckBooking != null) psCheckBooking.close(); } catch (Exception ignored) {}
    try { if (psUpdatePayment != null) psUpdatePayment.close(); } catch (Exception ignored) {}
    try { if (con != null) con.close(); } catch (Exception ignored) {}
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
