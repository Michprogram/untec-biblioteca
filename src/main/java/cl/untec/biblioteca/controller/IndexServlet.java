package cl.untec.biblioteca.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Página raíz → redirige según sesión.
 */
public class IndexServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("usuario") != null) {
            String rol = (String) session.getAttribute("rol");
            if ("ADMIN".equals(rol)) {
                resp.sendRedirect(req.getContextPath() + "/admin/libros");
            } else {
                resp.sendRedirect(req.getContextPath() + "/usuario/catalogo");
            }
        } else {
            req.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(req, resp);
        }
    }
}
