/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import database.Dbconfig;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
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
public class CancelTicket extends HttpServlet {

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
        response.setContentType("text/html");

String bookingIdStr = request.getParameter("booking_id");
        String[] seatNumbers = request.getParameterValues("seat_number");

        if (bookingIdStr == null || bookingIdStr.trim().isEmpty()) {
            request.setAttribute("message", "Booking ID is required.");
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("cancel_ticket.jsp").forward(request, response);
            return;
        }

        if (seatNumbers == null || seatNumbers.length == 0) {
            request.setAttribute("message", "Please select at least one seat to cancel.");
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("cancel_ticket.jsp?booking_id=" + bookingIdStr).forward(request, response);
            return;
        }

        int bookingId = Integer.parseInt(bookingIdStr);
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bus", "root", "");

            // Step 1: Get bus_id and travel_date
            String busId = null;
            Date travelDate = null;

            ps = con.prepareStatement("SELECT bus_id, travel_date FROM bookingss WHERE booking_id = ?");
            ps.setInt(1, bookingId);
            rs = ps.executeQuery();
            if (rs.next()) {
                busId = rs.getString("bus_id");
                travelDate = rs.getDate("travel_date");
            }

            if (busId == null || travelDate == null) {
                request.setAttribute("message", "Invalid booking. Cannot process cancellation.");
                request.setAttribute("messageType", "error");
                request.getRequestDispatcher("cancel_ticket.jsp?booking_id=" + bookingId).forward(request, response);
                return;
            }

            rs.close();
            ps.close();

            // Step 2: Cancel each selected passenger and set fare to 0
            int cancelledCount = 0;
            for (String seat : seatNumbers) {
                ps = con.prepareStatement(
                    "UPDATE passengers SET status = 'cancelled', fare = 0 WHERE booking_id = ? AND seat_number = ? AND status <> 'cancelled'"
                );
                ps.setInt(1, bookingId);
                ps.setString(2, seat);
                int updated = ps.executeUpdate();
                if (updated > 0) {
                    cancelledCount++;
                }
                ps.close();
            }

            if (cancelledCount > 0) {
                // Step 3: Update available seats in bus_availability
                ps = con.prepareStatement(
                    "UPDATE bus_availability SET available_seats = available_seats + ? WHERE bus_id = ? AND travel_date = ?"
                );
                ps.setInt(1, cancelledCount);
                ps.setString(2, busId);
                ps.setDate(3, travelDate);
                ps.executeUpdate();
                ps.close();

                // Step 4: Check if all passengers for this booking are now cancelled
                ps = con.prepareStatement("SELECT COUNT(*) FROM passengers WHERE booking_id = ? AND status != 'cancelled'");
                ps.setInt(1, bookingId);
                rs = ps.executeQuery();
                boolean allCancelled = false;
                if (rs.next() && rs.getInt(1) == 0) {
                    allCancelled = true;
                }
                rs.close();
                ps.close();

                // Step 5: If all cancelled, set total_fare = 0
                if (allCancelled) {
                    ps = con.prepareStatement("UPDATE bookingss SET total_fare = 0 WHERE booking_id = ?");
                    ps.setInt(1, bookingId);
                    ps.executeUpdate();
                    ps.close();
                }

                // Step 6: Display message
                String msg = cancelledCount + " passenger(s) cancelled successfully.";
                if (allCancelled) {
                    msg += " All passengers are now cancelled. Total fare set to 0.";
                }
                request.setAttribute("message", msg);
                request.setAttribute("messageType", "success");

            } else {
                request.setAttribute("message", "No seats were cancelled. They might already be cancelled.");
                request.setAttribute("messageType", "error");
            }

        } catch (Exception e) {
            request.setAttribute("message", "Error during cancellation: " + e.getMessage());
            request.setAttribute("messageType", "error");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (con != null) con.close(); } catch (Exception ignored) {}
        }

        // Redirect back to cancel_ticket.jsp
        request.getRequestDispatcher("cancel_ticket.jsp?booking_id=" + bookingId).forward(request, response);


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
