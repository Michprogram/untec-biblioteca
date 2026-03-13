package cl.untec.biblioteca.controller;

import cl.untec.biblioteca.dao.LibroDAO;
import cl.untec.biblioteca.dao.PrestamoDAO;
import cl.untec.biblioteca.model.Libro;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Catálogo para usuarios (USUARIO).
 */
public class CatalogoServlet extends HttpServlet {

    private final LibroDAO    libroDAO    = new LibroDAO();
    private final PrestamoDAO prestamoDAO = new PrestamoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isUsuario(req)) { resp.sendRedirect(req.getContextPath() + "/"); return; }

        String q = req.getParameter("q");
        try {
            List<Libro> libros = (q != null && !q.isBlank()) ? libroDAO.search(q) : libroDAO.findAll();
            req.setAttribute("libros", libros);
            req.setAttribute("q", q);
        } catch (Exception e) {
            req.setAttribute("libros", List.of());
        }
        req.getRequestDispatcher("/WEB-INF/views/user/catalogo.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isUsuario(req)) { resp.sendRedirect(req.getContextPath() + "/"); return; }

        String accion = req.getParameter("accion");
        HttpSession session = req.getSession(false);
        int usuarioId = (int) session.getAttribute("usuarioId");

        try {
            if ("solicitar".equals(accion)) {
                int libroId = Integer.parseInt(req.getParameter("libroId"));
                Libro libro = libroDAO.findById(libroId);
                if (libro != null && libro.isDisponible()) {
                    prestamoDAO.create(libroId, usuarioId);
                    libroDAO.updateEstado(libroId, "PRESTADO");
                }
            }
        } catch (Exception e) {
            // log error
        }
        resp.sendRedirect(req.getContextPath() + "/usuario/catalogo");
    }

    private boolean isUsuario(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        return s != null && s.getAttribute("rol") != null;
    }
}
