package cl.untec.biblioteca.dao;

import cl.untec.biblioteca.model.Usuario;
import cl.untec.biblioteca.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {

    /** Busca usuario por email para login. */
    public Usuario findByEmail(String email) throws SQLException {
        String sql = "SELECT * FROM usuarios WHERE email = ? AND activo = 1";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        }
        return null;
    }

    /** Verifica credenciales y retorna el usuario si son válidas. */
public Usuario authenticate(String email, String rawPassword) throws SQLException {
    Usuario u = findByEmail(email);
    if (u != null && rawPassword.equals(u.getContrasena())) {
        return u;
    }
    return null;
}

    /** Crea un nuevo usuario (rol USUARIO). */
    public boolean create(Usuario u) throws SQLException {
        String sql = "INSERT INTO usuarios (nombre, email, contrasena, rut, telefono, rol) VALUES (?,?,?,?,?,?)";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, u.getNombre());
            ps.setString(2, u.getEmail());
            ps.setString(3, BCrypt.hashpw(u.getContrasena(), BCrypt.gensalt()));
            ps.setString(4, u.getRut());
            ps.setString(5, u.getTelefono());
            ps.setString(6, "USUARIO");
            return ps.executeUpdate() > 0;
        }
    }

    /** Verifica si ya existe un email registrado. */
    public boolean emailExiste(String email) throws SQLException {
        String sql = "SELECT COUNT(*) FROM usuarios WHERE email = ?";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            return rs.next() && rs.getInt(1) > 0;
        }
    }

    /** Verifica si ya existe un RUT registrado. */
    public boolean rutExiste(String rut) throws SQLException {
        String sql = "SELECT COUNT(*) FROM usuarios WHERE rut = ?";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, rut);
            ResultSet rs = ps.executeQuery();
            return rs.next() && rs.getInt(1) > 0;
        }
    }

    /** Lista todos los usuarios con rol USUARIO. */
    public List<Usuario> findAllUsuarios() throws SQLException {
        List<Usuario> lista = new ArrayList<>();
        String sql = "SELECT * FROM usuarios WHERE rol='USUARIO' AND activo=1 ORDER BY nombre";
        try (Connection cn = DBConnection.getConnection();
             Statement st = cn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    private Usuario map(ResultSet rs) throws SQLException {
        Usuario u = new Usuario();
        u.setId(rs.getInt("id"));
        u.setNombre(rs.getString("nombre"));
        u.setEmail(rs.getString("email"));
        u.setContrasena(rs.getString("contrasena"));
        u.setRut(rs.getString("rut"));
        u.setTelefono(rs.getString("telefono"));
        u.setRol(rs.getString("rol"));
        u.setActivo(rs.getBoolean("activo"));
        Timestamp ts = rs.getTimestamp("creado_en");
        if (ts != null) u.setCreadoEn(ts.toLocalDateTime());
        return u;
    }
}
