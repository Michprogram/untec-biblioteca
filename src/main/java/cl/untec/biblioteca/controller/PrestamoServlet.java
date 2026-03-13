package cl.untec.biblioteca.controller;

import cl.untec.biblioteca.dao.LibroDAO;
import cl.untec.biblioteca.dao.PrestamoDAO;
import cl.untec.biblioteca.model.Prestamo;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Gestión de préstamos activos (solo ADMIN).
 */
public class PrestamoServlet extends HttpServlet {

    private final PrestamoDAO prestamoDAO = new PrestamoDAO();
    private final LibroDAO    libroDAO    = new LibroDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) { resp.sendRedirect(req.getContextPath() + "/"); return; }

        try {
            List<Prestamo> prestamos = prestamoDAO.findAll();
            req.setAttribute("prestamos", prestamos);
        } catch (Exception e) {
            req.setAttribute("prestamos", List.of());
        }
        req.getRequestDispatcher("/WEB-INF/views/admin/prestamos.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) { resp.sendRedirect(req.getContextPath() + "/"); return; }

        String accion = req.getParameter("accion");
        if ("devolver".equals(accion)) {
            try {
                int prestamoId = Integer.parseInt(req.getParameter("prestamoId"));
                int libroId    = Integer.parseInt(req.getParameter("libroId"));
                prestamoDAO.registrarDevolucion(prestamoId);
                libroDAO.updateEstado(libroId, "DISPONIBLE");
            } catch (Exception e) {
                // log error
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/prestamos");
    }

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        return s != null && "ADMIN".equals(s.getAttribute("rol"));
    }
}
