package cl.untec.biblioteca.controller;

import cl.untec.biblioteca.dao.LibroDAO;
import cl.untec.biblioteca.dao.PrestamoDAO;
import cl.untec.biblioteca.dao.UsuarioDAO;
import cl.untec.biblioteca.model.Libro;
import cl.untec.biblioteca.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Gestión del catálogo de libros (solo ADMIN).
 * GET  /admin/libros          → lista catálogo
 * GET  /admin/libros/nuevo    → form nuevo libro
 * GET  /admin/libros/editar?id=X  → form editar
 * GET  /admin/libros/prestar?id=X → form prestar
 * POST /admin/libros          → acción (crear/editar/eliminar/prestar)
 */
public class LibroServlet extends HttpServlet {

    private final LibroDAO    libroDAO    = new LibroDAO();
    private final UsuarioDAO  usuarioDAO  = new UsuarioDAO();
    private final PrestamoDAO prestamoDAO = new PrestamoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) { resp.sendRedirect(req.getContextPath() + "/"); return; }

        String path = req.getPathInfo(); // null o "/nuevo" "/editar" "/prestar"

        if (path == null || path.equals("/")) {
            // Catálogo con búsqueda
            String q = req.getParameter("q");
            List<Libro> libros = null;
            try {
                libros = (q != null && !q.isBlank()) ? libroDAO.search(q) : libroDAO.findAll();
            } catch (Exception e) { libros = List.of(); }
            req.setAttribute("libros", libros);
            req.setAttribute("q", q);
            req.getRequestDispatcher("/WEB-INF/views/admin/catalogo.jsp").forward(req, resp);

        } else if (path.equals("/nuevo")) {
            req.getRequestDispatcher("/WEB-INF/views/admin/libro-form.jsp").forward(req, resp);

        } else if (path.equals("/editar")) {
            int id = Integer.parseInt(req.getParameter("id"));
            try {
                Libro libro = libroDAO.findById(id);
                req.setAttribute("libro", libro);
            } catch (Exception e) { /* ignorar */ }
            req.getRequestDispatcher("/WEB-INF/views/admin/libro-form.jsp").forward(req, resp);

        } else if (path.equals("/prestar")) {
            int id = Integer.parseInt(req.getParameter("id"));
            try {
                Libro libro = libroDAO.findById(id);
                List<Usuario> usuarios = usuarioDAO.findAllUsuarios();
                req.setAttribute("libro", libro);
                req.setAttribute("usuarios", usuarios);
            } catch (Exception e) { /* ignorar */ }
            req.getRequestDispatcher("/WEB-INF/views/admin/prestar-form.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) { resp.sendRedirect(req.getContextPath() + "/"); return; }

        String accion = req.getParameter("accion");
        String ctx = req.getContextPath();

        try {
            switch (accion == null ? "" : accion) {
                case "crear" -> {
                    Libro l = new Libro();
                    l.setTitulo(req.getParameter("titulo"));
                    l.setAutor(req.getParameter("autor"));
                    l.setGenero(req.getParameter("genero"));
                    libroDAO.create(l);
                }
                case "editar" -> {
                    Libro l = new Libro();
                    l.setId(Integer.parseInt(req.getParameter("id")));
                    l.setTitulo(req.getParameter("titulo"));
                    l.setAutor(req.getParameter("autor"));
                    l.setGenero(req.getParameter("genero"));
                    libroDAO.update(l);
                }
                case "eliminar" -> {
                    int id = Integer.parseInt(req.getParameter("id"));
                    libroDAO.delete(id);
                }
                case "prestar" -> {
                    int libroId   = Integer.parseInt(req.getParameter("libroId"));
                    int usuarioId = Integer.parseInt(req.getParameter("usuarioId"));
                    prestamoDAO.create(libroId, usuarioId);
                    libroDAO.updateEstado(libroId, "PRESTADO");
                }
            }
        } catch (Exception e) {
            req.setAttribute("error", "Error al procesar la solicitud: " + e.getMessage());
        }
        resp.sendRedirect(ctx + "/admin/libros");
    }

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        return s != null && "ADMIN".equals(s.getAttribute("rol"));
    }
}
