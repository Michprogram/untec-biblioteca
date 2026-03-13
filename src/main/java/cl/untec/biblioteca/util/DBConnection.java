package cl.untec.biblioteca.util;

import jakarta.servlet.ServletContext;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Utilidad para gestionar la conexión JDBC con MariaDB.
 */
public class DBConnection {

    private static String url;
    private static String user;
    private static String password;

    /** Inicializa los parámetros desde el contexto de la aplicación. */
    public static void init(ServletContext ctx) {
        url      = ctx.getInitParameter("db.url");
        user     = ctx.getInitParameter("db.user");
        password = ctx.getInitParameter("db.password");
        String driver = ctx.getInitParameter("db.driver");
        try {
            Class.forName(driver);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Driver JDBC no encontrado: " + driver, e);
        }
    }

    /** Retorna una nueva conexión a la base de datos. */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url, user, password);
    }

    private DBConnection() {}
}
