package cl.untec.controlador;

import java.io.IOException;
import java.util.List;

import cl.untec.dao.PrestamoDAO;
import cl.untec.modelo.Prestamo;
import cl.untec.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/prestamos")
public class PrestamoServlet extends HttpServlet {

    private final PrestamoDAO prestamoDAO = new PrestamoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuarioLogueado");

        // Seguridad: Si no hay usuario en sesión, al login
        if (usuario == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        String accion = request.getParameter("accion");
        String idParam = request.getParameter("id"); // Este ID sirve para libro o para préstamo según la acción

        // ACCIÓN: SOLICITAR PRÉSTAMO
        if ("solicitar".equals(accion) && idParam != null) {
            try {
                int idLibro = Integer.parseInt(idParam);
                boolean exito = prestamoDAO.registrar(usuario.getId(), idLibro);

                if (exito) {
                    session.setAttribute("mensaje", "¡Préstamo realizado con éxito!");
                } else {
                    session.setAttribute("error", "No hay stock disponible o ya tienes este libro.");
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
            response.sendRedirect("prestamos?accion=listar");
            
        // ACCIÓN: LISTAR PRÉSTAMOS (Ver Mis Préstamos)
        } else if ("listar".equals(accion)) {
            List<Prestamo> lista = prestamoDAO.listarPorUsuario(usuario.getId());
            request.setAttribute("misPrestamos", lista);
            request.getRequestDispatcher("mis-prestamos.jsp").forward(request, response);

        } else if ("devolver".equals(accion) && idParam != null) {
            try {
                int idPrestamo = Integer.parseInt(idParam);
                
                boolean exito = prestamoDAO.devolver(idPrestamo);

                if (exito) {
                    session.setAttribute("mensaje", "Libro devuelto correctamente.");
                } else {
                    session.setAttribute("error", "Hubo un problema al devolver el libro.");
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
            response.sendRedirect("prestamos?accion=listar");
            
        } else {
            response.sendRedirect("libros");
        }
    }
}