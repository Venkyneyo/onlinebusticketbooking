/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package database;

import com.mysql.jdbc.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 *
 * @author DELL
 */
public class Dbconfig {
    public Connection getconnection()
    {
        try 
        {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con= (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/bus", "root", "");
            return con;
            
        }
         catch (ClassNotFoundException | SQLException e) 
        {
            System.out.println(e.getMessage());
        }
        return null;
    }
    
}
