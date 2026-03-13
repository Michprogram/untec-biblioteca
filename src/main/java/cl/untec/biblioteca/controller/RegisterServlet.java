package cl.untec.biblioteca.controller;

import cl.untec.biblioteca.dao.UsuarioDAO;
import cl.untec.biblioteca.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class RegisterServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String nombre    = req.getParameter("nombre");
        String email     = req.getParameter("email");
        String password  = req.getParameter("password");
        String rut       = req.getParameter("rut");
        String telefono  = req.getParameter("telefono");

        // Validaciones básicas
        if (nombre == null || nombre.isBlank() ||
            email == null || email.isBlank() ||
            password == null || password.length() < 6 ||
            rut == null || rut.isBlank()) {
            req.setAttribute("error", "Todos los campos son obligatorios y la contraseña debe tener al menos 6 caracteres.");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            return;
        }

        try {
            if (usuarioDAO.emailExiste(email)) {
                req.setAttribute("error", "El correo ya está registrado.");
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
                return;
            }
            if (usuarioDAO.rutExiste(rut)) {
                req.setAttribute("error", "El RUT ya está registrado.");
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
                return;
            }

            Usuario u = new Usuario();
            u.setNombre(nombre);
            u.setEmail(email);
            u.setContrasena(password);
            u.setRut(rut);
            u.setTelefono(telefono);

            usuarioDAO.create(u);
            req.setAttribute("success", "Cuenta creada con éxito. Ya puedes iniciar sesión.");
            req.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Error al registrar. Intente de nuevo.");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
        }
    }
}
