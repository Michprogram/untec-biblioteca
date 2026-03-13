package cl.untec.biblioteca.dao;

import cl.untec.biblioteca.model.Prestamo;
import cl.untec.biblioteca.util.DBConnection;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class PrestamoDAO {

    private static final String SELECT_ENRIQUECIDO =
        "SELECT p.*, l.titulo AS titulo_libro, l.autor AS autor_libro, " +
        "u.nombre AS nombre_usuario, u.rut AS rut_usuario, " +
        "u.telefono AS telefono_usuario, u.email AS email_usuario " +
        "FROM prestamos p " +
        "JOIN libros l ON p.libro_id = l.id " +
        "JOIN usuarios u ON p.usuario_id = u.id ";

    /** Lista todos los préstamos (vista admin). */
    public List<Prestamo> findAll() throws SQLException {
        List<Prestamo> lista = new ArrayList<>();
        String sql = SELECT_ENRIQUECIDO + "ORDER BY p.fecha_prestamo DESC";
        try (Connection cn = DBConnection.getConnection();
             Statement st = cn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    /** Lista préstamos activos (sin devolver). */
    public List<Prestamo> findActivos() throws SQLException {
        List<Prestamo> lista = new ArrayList<>();
        String sql = SELECT_ENRIQUECIDO + "WHERE p.estado='ACTIVO' ORDER BY p.fecha_prestamo DESC";
        try (Connection cn = DBConnection.getConnection();
             Statement st = cn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    /** Historial de préstamos de un usuario. */
    public List<Prestamo> findByUsuario(int usuarioId) throws SQLException {
        List<Prestamo> lista = new ArrayList<>();
        String sql = SELECT_ENRIQUECIDO + "WHERE p.usuario_id=? ORDER BY p.fecha_prestamo DESC";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, usuarioId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    /** Crea un nuevo préstamo. */
    public boolean create(int libroId, int usuarioId) throws SQLException {
        String sql = "INSERT INTO prestamos (libro_id, usuario_id, fecha_prestamo, estado) VALUES (?,?,?,?)";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, libroId);
            ps.setInt(2, usuarioId);
            ps.setDate(3, Date.valueOf(LocalDate.now()));
            ps.setString(4, "ACTIVO");
            return ps.executeUpdate() > 0;
        }
    }

    /** Registra la devolución de un préstamo. */
    public boolean registrarDevolucion(int prestamoId) throws SQLException {
        String sql = "UPDATE prestamos SET estado='DEVUELTO', fecha_devolucion=? WHERE id=?";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setDate(1, Date.valueOf(LocalDate.now()));
            ps.setInt(2, prestamoId);
            return ps.executeUpdate() > 0;
        }
    }

    /** Verifica si un libro ya está prestado activamente. */
    public boolean libroEstaPrestado(int libroId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM prestamos WHERE libro_id=? AND estado='ACTIVO'";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, libroId);
            ResultSet rs = ps.executeQuery();
            return rs.next() && rs.getInt(1) > 0;
        }
    }

    private Prestamo map(ResultSet rs) throws SQLException {
        Prestamo p = new Prestamo();
        p.setId(rs.getInt("id"));
        p.setLibroId(rs.getInt("libro_id"));
        p.setUsuarioId(rs.getInt("usuario_id"));
        Date fp = rs.getDate("fecha_prestamo");
        if (fp != null) p.setFechaPrestamo(fp.toLocalDate());
        Date fd = rs.getDate("fecha_devolucion");
        if (fd != null) p.setFechaDevolucion(fd.toLocalDate());
        p.setEstado(rs.getString("estado"));
        p.setTituloLibro(rs.getString("titulo_libro"));
        p.setAutorLibro(rs.getString("autor_libro"));
        p.setNombreUsuario(rs.getString("nombre_usuario"));
        p.setRutUsuario(rs.getString("rut_usuario"));
        p.setTelefonoUsuario(rs.getString("telefono_usuario"));
        p.setEmailUsuario(rs.getString("email_usuario"));
        return p;
    }
}
