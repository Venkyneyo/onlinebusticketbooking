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
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author DELL
 */
public class AssignRoute extends HttpServlet {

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
       String busId = request.getParameter("bus_id");
String routeIdStr = request.getParameter("route_id");

response.setContentType("text/html");
PrintWriter out = response.getWriter();

if (busId == null || routeIdStr == null || busId.trim().isEmpty() || routeIdStr.trim().isEmpty()) {
    out.println("<script>alert('Please select both bus and route.'); window.history.back();</script>");
    return;
}

Connection con = null;
PreparedStatement fetchSeats = null;
PreparedStatement delete = null;
PreparedStatement insert = null;
ResultSet seatResult = null;

try {
    int routeId = Integer.parseInt(routeIdStr);
    con = new database.Dbconfig().getconnection();

    // Step 1: Fetch total seats from bus table
    fetchSeats = con.prepareStatement("SELECT total_seats FROM buses WHERE bus_id = ?");
    fetchSeats.setString(1, busId);
    seatResult = fetchSeats.executeQuery();

    int totalSeats = -1;
    if (seatResult.next()) {
        totalSeats = seatResult.getInt("total_seats");
    }

    if (totalSeats <= 0) {
        out.println("<script>alert('Total seats not found for selected bus. Please check bus setup.'); window.history.back();</script>");
        return;
    }

    // Step 2: Delete any existing route assignment for this bus
    delete = con.prepareStatement("DELETE FROM assigned_routes WHERE bus_id = ?");
    delete.setString(1, busId);
    delete.executeUpdate();

    // Step 3: Insert new assignment
    insert = con.prepareStatement("INSERT INTO assigned_routes (bus_id, route_id, total_seats) VALUES (?, ?, ?)");
    insert.setString(1, busId);
    insert.setInt(2, routeId);
    insert.setInt(3, totalSeats);

    int rows = insert.executeUpdate();

    if (rows > 0) {
        out.println("<script>alert('Route assigned successfully!'); window.location='viewBus_route.jsp';</script>");
    } else {
        out.println("<script>alert('Failed to assign route.'); window.history.back();</script>");
    }

} catch (NumberFormatException nfe) {
    out.println("<script>alert('Invalid input detected.'); window.history.back();</script>");
} catch (Exception e) {
    e.printStackTrace();
    out.println("<script>alert('Error: " + e.getMessage().replace("'", "") + "'); window.history.back();</script>");
} finally {
    try { if (seatResult != null) seatResult.close(); } catch (Exception ignored) {}
    try { if (fetchSeats != null) fetchSeats.close(); } catch (Exception ignored) {}
    try { if (delete != null) delete.close(); } catch (Exception ignored) {}
    try { if (insert != null) insert.close(); } catch (Exception ignored) {}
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
