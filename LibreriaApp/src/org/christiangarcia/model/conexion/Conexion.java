/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.christiangarcia.model.conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;


public class Conexion {
    //String de conexion 
    //URL
    private static final String URL =
            "jdbc:mysql://localhost:3306/edutech_in4cm?serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "Panqueics@123";

    public static Connection conectar() throws SQLException{
        Connection conexion = null;
        
        try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        conexion = DriverManager.getConnection(URL, USER, PASSWORD);
    } catch (ClassNotFoundException e) {
       System.err.print("ERROR: no hay driver");
    }
        return conexion;
        
    }
}




























