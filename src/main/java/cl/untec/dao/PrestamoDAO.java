package cl.untec.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import cl.untec.modelo.Prestamo;

public class PrestamoDAO {
    public List<Prestamo> listarPorUsuario(int idUsuario) {
        List<Prestamo> lista = new ArrayList<>();
        String sql = "SELECT p.*, l.titulo FROM prestamos p " +
                     "JOIN libros l ON p.id_libro = l.id_libro " +
                     "WHERE p.id_usuario = ?";

        try (Connection conn = ConexionBD.obtenerConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Prestamo p = new Prestamo();
                    p.setIdPrestamo(rs.getInt("id_prestamo"));
                    p.setIdUsuario(rs.getInt("id_usuario"));
                    p.setIdLibro(rs.getInt("id_libro"));
                    p.setFechaPrestamo(rs.getDate("fecha_prestamo"));
                    p.setTituloLibro(rs.getString("titulo"));
                    lista.add(p);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public boolean registrar(int idUsuario, int idLibro) {
        String sqlPrestamo = "INSERT INTO prestamos (id_usuario, id_libro, fecha_prestamo) VALUES (?, ?, CURDATE())";
        String sqlStock = "UPDATE libros SET stock = stock - 1 WHERE id_libro = ? AND stock > 0";

        try (Connection conn = ConexionBD.obtenerConexion()) {
            conn.setAutoCommit(false);
            try (PreparedStatement psP = conn.prepareStatement(sqlPrestamo);
                 PreparedStatement psS = conn.prepareStatement(sqlStock)) {
                
                psP.setInt(1, idUsuario);
                psP.setInt(2, idLibro);
                int filasP = psP.executeUpdate();

                psS.setInt(1, idLibro);
                int filasS = psS.executeUpdate();

                if (filasP > 0 && filasS > 0) {
                    conn.commit();
                    return true;
                }
                conn.rollback();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean devolver(int idPrestamo) {
        String sqlGetLibro = "SELECT id_libro FROM prestamos WHERE id_prestamo = ?";
        String sqlDelete = "DELETE FROM prestamos WHERE id_prestamo = ?";
        String sqlStock = "UPDATE libros SET stock = stock + 1 WHERE id_libro = ?";

        try (Connection conn = ConexionBD.obtenerConexion()) {
            conn.setAutoCommit(false);
            
            int idLibro = -1;
            try (PreparedStatement psG = conn.prepareStatement(sqlGetLibro)) {
                psG.setInt(1, idPrestamo);
                try (ResultSet rs = psG.executeQuery()) {
                    if (rs.next()) idLibro = rs.getInt("id_libro");
                }
            }

            if (idLibro != -1) {
                try (PreparedStatement psD = conn.prepareStatement(sqlDelete)) {
                    psD.setInt(1, idPrestamo);
                    psD.executeUpdate();
                }
                try (PreparedStatement psS = conn.prepareStatement(sqlStock)) {
                    psS.setInt(1, idLibro);
                    psS.executeUpdate();
                }
                conn.commit();
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}