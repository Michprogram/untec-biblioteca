package cl.untec.biblioteca.util;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

/**
 * Inicializa la aplicación al arrancar Tomcat.
 */
@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        DBConnection.init(sce.getServletContext());
        System.out.println("[UNTEC] Biblioteca Digital iniciada correctamente.");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("[UNTEC] Biblioteca Digital detenida.");
    }
}
