package cl.untec.dao;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class ConexionBD {
    private static final Properties props = new Properties();

    static {
        try (InputStream input = ConexionBD.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (input == null) {
                System.err.println("Error: No se encontró el archivo db.properties en el classpath");
            } else {
                props.load(input);
                Class.forName("org.mariadb.jdbc.Driver");
            }
        } catch (IOException | ClassNotFoundException e) {
            System.err.println("Error al cargar la configuración de la base de datos");
            e.printStackTrace();
        }
    }

    public static Connection obtenerConexion() {
        try {
            return DriverManager.getConnection(
                props.getProperty("db.url"),
                props.getProperty("db.user"),
                props.getProperty("db.password")
            );
        } catch (SQLException e) {
            System.err.println("Error: No se pudo establecer la conexión con MariaDB");
            e.printStackTrace();
            return null;
        }
    }
}