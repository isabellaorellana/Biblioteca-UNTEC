package cl.untec.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import cl.untec.modelo.Libro;

public class LibroDAO {

    public List<Libro> listarTodos() {
        List<Libro> lista = new ArrayList<>();
        String sql = "SELECT * FROM libros";
        try (Connection conn = ConexionBD.obtenerConexion();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Libro l = new Libro();
                l.setIdLibro(rs.getInt("id_libro"));
                l.setTitulo(rs.getString("titulo"));
                l.setAutor(rs.getString("autor"));
                l.setIsbn(rs.getString("isbn"));
                l.setStock(rs.getInt("stock"));
                l.setSinopsis(rs.getString("sinopsis"));
                l.setPortadaUrl(rs.getString("portada_url"));
                lista.add(l);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    public Libro obtenerPorId(int id) {
        Libro l = null;
        String sql = "SELECT * FROM libros WHERE id_libro = ?";
        try (Connection conn = ConexionBD.obtenerConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    l = new Libro();
                    l.setIdLibro(rs.getInt("id_libro"));
                    l.setTitulo(rs.getString("titulo"));
                    l.setAutor(rs.getString("autor"));
                    l.setIsbn(rs.getString("isbn"));
                    l.setStock(rs.getInt("stock"));
                    l.setSinopsis(rs.getString("sinopsis"));
                    l.setPortadaUrl(rs.getString("portada_url"));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return l;
    }
}