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
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author DELL
 */
public class AddRoute extends HttpServlet {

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
        response.setContentType("text/html");

        String routeName = request.getParameter("route_name");
String[] stopNames = request.getParameterValues("stop_names");
String[] fares = request.getParameterValues("fares");
String[] stopTimes = request.getParameterValues("stop_times");

if (stopNames == null || stopNames.length < 2) {
    response.getWriter().println("<script>alert('At least 2 stops are required'); window.history.back();</script>");
    return;
}

Connection con = null;
PreparedStatement routePs = null;
PreparedStatement stopPs = null;
ResultSet rs = null;

try {
    con = new database.Dbconfig().getconnection();

    // Insert into routes
    routePs = con.prepareStatement("INSERT INTO routes(route_name) VALUES (?)", Statement.RETURN_GENERATED_KEYS);
    routePs.setString(1, routeName);
    routePs.executeUpdate();

    rs = routePs.getGeneratedKeys();
    int routeId = rs.next() ? rs.getInt(1) : 0;

    if (routeId == 0) {
        throw new Exception("Failed to get generated route_id.");
    }

    // Insert into route_stops with stop_time
    stopPs = con.prepareStatement(
        "INSERT INTO route_stops(route_id, stop_name, stop_order, fare_to_next, stop_time) VALUES (?, ?, ?, ?, ?)"
    );

    for (int i = 0; i < stopNames.length; i++) {
        stopPs.setInt(1, routeId);
        stopPs.setString(2, stopNames[i]);
        stopPs.setInt(3, i + 1);

        if (fares != null && i < fares.length && fares[i] != null && !fares[i].trim().isEmpty()) {
            stopPs.setInt(4, Integer.parseInt(fares[i]));
        } else {
            stopPs.setNull(4, java.sql.Types.INTEGER);
        }

        if (stopTimes != null && i < stopTimes.length && stopTimes[i] != null && !stopTimes[i].trim().isEmpty()) {
            // stopTimes[i] format is "HH:mm"
            // Convert to java.sql.Time by adding seconds ":00"
            stopPs.setTime(5, java.sql.Time.valueOf(stopTimes[i] + ":00"));
        } else {
            stopPs.setNull(5, java.sql.Types.TIME);
        }

        stopPs.addBatch();
    }

    stopPs.executeBatch();

    response.getWriter().println("<script>alert('Route added successfully!'); location='add_route.jsp';</script>");

} catch (Exception e) {
    e.printStackTrace();
    response.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
} finally {
    try { if (rs != null) rs.close(); } catch (Exception ignored) {}
    try { if (routePs != null) routePs.close(); } catch (Exception ignored) {}
    try { if (stopPs != null) stopPs.close(); } catch (Exception ignored) {}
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
