package cl.untec.controlador;

import java.io.IOException;

import cl.untec.dao.UsuarioDAO;
import cl.untec.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UsuarioServlet")
public class UsuarioServlet extends HttpServlet {
    private UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        String idStr = request.getParameter("id_usuario");
        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Usuario user = new Usuario();
        user.setNombre(nombre);
        user.setEmail(email);
        user.setPassword(password);

        HttpSession session = request.getSession();

        if (idStr == null || idStr.trim().isEmpty()) {
            if (usuarioDAO.registrar(user)) {
                response.sendRedirect("index.jsp?msg=Cuenta creada con exito");
            } else {
                response.sendRedirect("perfil.jsp?error=No se pudo crear la cuenta");
            }
        } else {
            int id = Integer.parseInt(idStr);
            user.setId(id);
            
            if (usuarioDAO.actualizar(user)) {
                session.setAttribute("usuarioLogueado", user);
                response.sendRedirect("libros");
            } else {
                response.sendRedirect("perfil.jsp?error=Error al actualizar");
            }
        }
    }
}