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
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author DELL
 */
public class DownloadPassengerCSVServlet extends HttpServlet {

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
        String travelDate = request.getParameter("travel_date");

        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=passenger_list_" + busId + "_" + travelDate + ".csv");

        PrintWriter out = response.getWriter();
        out.println("Booking Ref,Source,Destination,Seat Number,Passenger Name,Age,Gender,Fare");

        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bus", "root", "");

            String query = "SELECT b.booking_ref, b.source_stop, b.destination_stop, p.seat_number, p.passenger_name, p.age, p.gender, p.fare " +
                           "FROM bookingss b JOIN passengers p ON b.booking_id = p.booking_id " +
                           "WHERE b.bus_id = ? AND b.travel_date = ? AND p.status != 'cancelled' " +
                           "ORDER BY p.seat_number ASC";

            pst = con.prepareStatement(query);
            pst.setString(1, busId);
            pst.setString(2, travelDate);
            rs = pst.executeQuery();

            while (rs.next()) {
                out.printf("%s,%s,%s,%s,%s,%d,%s,%d\n",
                        rs.getString("booking_ref"),
                        rs.getString("source_stop"),
                        rs.getString("destination_stop"),
                        rs.getString("seat_number"),
                        rs.getString("passenger_name"),
                        rs.getInt("age"),
                        rs.getString("gender"),
                        rs.getInt("fare"));
            }
        } catch (Exception e) {
            out.println("Error," + e.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (pst != null) pst.close(); } catch (Exception ignored) {}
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
