package config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    Connection con;

    public Connection getConexion() {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ecommerce",
                    "root",
                    ""
            );

            System.out.println("Conexión exitosa");

        } catch (ClassNotFoundException | SQLException e) {

            System.out.println("Error: " + e);

        }

        return con;
    }
}
