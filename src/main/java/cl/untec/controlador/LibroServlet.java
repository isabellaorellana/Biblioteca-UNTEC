package cl.untec.controlador;

import java.io.IOException;
import java.util.List;

import cl.untec.dao.LibroDAO;
import cl.untec.modelo.Libro;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/libros")
public class LibroServlet extends HttpServlet {
    private final LibroDAO libroDAO = new LibroDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");

        if ("detalle".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Libro libro = libroDAO.obtenerPorId(id);
            request.setAttribute("libro", libro);
            request.getRequestDispatcher("detalle-libro.jsp").forward(request, response);
        } else {
            List<Libro> lista = libroDAO.listarTodos();
            request.setAttribute("libros", lista);
            request.getRequestDispatcher("catalogo.jsp").forward(request, response);
        }
    }
}