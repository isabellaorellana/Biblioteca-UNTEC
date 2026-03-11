<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Perfil - Biblioteca UNTEC</title>
    <style>
        body { font-family: 'Segoe UI', Arial; background: #f4f7f6; display: flex; justify-content: center; padding-top: 50px; }
        .card { background: white; padding: 25px; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); width: 350px; }
        h2 { text-align: center; color: #2c3e50; }
        label { font-weight: bold; color: #34495e; font-size: 0.9em; }
        input { width: 100%; padding: 10px; margin: 8px 0 18px 0; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        button { width: 100%; padding: 12px; background: #3498db; color: white; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; }
        button:hover { background: #2980b9; }
        .footer { text-align: center; margin-top: 15px; }
        .footer a { color: #7f8c8d; text-decoration: none; font-size: 0.9em; }
        .error { color: #e74c3c; font-size: 0.85em; text-align: center; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="card">
        <h2>${usuarioLogueado != null ? "Mi Perfil" : "Crear Cuenta"}</h2>

        <c:if test="${not empty param.error}">
            <p class="error">${param.error}</p>
        </c:if>

        <form action="UsuarioServlet" method="post">
            <input type="hidden" name="id_usuario" value="${usuarioLogueado != null ? usuarioLogueado.id : ''}">
            
            <label>Nombre Completo:</label>
            <input type="text" name="nombre" value="${usuarioLogueado != null ? usuarioLogueado.nombre : ''}" required>
            
            <label>Correo Electrónico:</label>
            <input type="email" name="email" value="${usuarioLogueado != null ? usuarioLogueado.email : ''}" required>
            
            <label>Contraseña:</label>
            <input type="password" name="password" value="${usuarioLogueado != null ? usuarioLogueado.password : ''}" required>
            
            <button type="submit">
                ${usuarioLogueado != null ? "Guardar Cambios" : "Registrarse"}
            </button>
        </form>

        <div class="footer">
            <a href="${usuarioLogueado != null ? 'libros' : 'index.jsp'}">
                <i class="fas fa-times"></i> Cancelar y Volver
            </a>
        </div>
    </div>
</body>
</html>