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
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author DELL
 */
public class UpdateSeat extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
     private static final String JDBC_DRIVER = "com.mysql.jdbc.Driver";
    private static final String DB_URL = "jdbc:mysql://localhost:3306/bus";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "";
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        response.setContentType("text/html");
String busId = request.getParameter("bus_id");
String seatNumber = request.getParameter("seat_number");
String status = request.getParameter("status");

if(busId == null || seatNumber == null || status == null
   || busId.trim().isEmpty() || seatNumber.trim().isEmpty() || status.trim().isEmpty()) {
    request.setAttribute("message", "Please fill all the fields.");
    request.setAttribute("messageType", "error");
    request.getRequestDispatcher("AdminUpdateSeats.jsp").forward(request, response);
    return;
}

Connection conn = null;
PreparedStatement pstmt = null;

try {
    Class.forName(JDBC_DRIVER);
    conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

    String sql = "UPDATE bookings SET status=? WHERE bus_id=? AND seat_number=?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, status);
    pstmt.setString(2, busId);
    pstmt.setString(3, seatNumber);

    int updatedRows = pstmt.executeUpdate();

    if(updatedRows > 0) {
        request.setAttribute("message", "Seat " + seatNumber + " status updated to '" + status + "' for Bus ID " + busId + ".");
        request.setAttribute("messageType", "success");
    } else {
        request.setAttribute("message", "Booking not found or no changes made.");
        request.setAttribute("messageType", "error");
    }
} catch(Exception e) {
    e.printStackTrace();
    request.setAttribute("message", "Error: " + e.getMessage());
    request.setAttribute("messageType", "error");
} finally {
    try {
        if(pstmt != null) pstmt.close();
        if(conn != null) conn.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
}

request.getRequestDispatcher("AdminUpdateSeats.jsp").forward(request, response);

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
