package cl.untec.biblioteca.controller;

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
 * Historial de préstamos del usuario autenticado.
 */
public class MisPrestamosServlet extends HttpServlet {

    private final PrestamoDAO prestamoDAO = new PrestamoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("usuarioId") == null) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }

        int usuarioId = (int) session.getAttribute("usuarioId");
        try {
            List<Prestamo> prestamos = prestamoDAO.findByUsuario(usuarioId);
            req.setAttribute("prestamos", prestamos);
        } catch (Exception e) {
            req.setAttribute("prestamos", List.of());
        }
        req.getRequestDispatcher("/WEB-INF/views/user/mis-prestamos.jsp").forward(req, resp);
    }
}
