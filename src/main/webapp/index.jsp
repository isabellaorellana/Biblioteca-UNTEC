<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Biblioteca Digital UNTEC</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            height: 100vh; 
            margin: 0; 
            background-color: #f0f2f5;
        }
        .login-container {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            width: 320px; /* Un poco más ancho para que quepa bien todo */
        }
        h1 { font-size: 24px; text-align: center; color: #333; }
        .error-msg { color: red; font-size: 14px; text-align: center; }
        .success-msg { color: green; font-size: 14px; text-align: center; }
        input { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        button { width: 100%; padding: 10px; background-color: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer; margin-top: 10px; }
        button:hover { background-color: #0056b3; }
        .footer-links { text-align: center; margin-top: 20px; font-size: 14px; }
        .footer-links a { color: #007bff; text-decoration: none; }
        .footer-links a:hover { text-decoration: underline; }
    </style>
</head>
<body>

    <div class="login-container">
        <h1>Biblioteca UNTEC</h1>
        
        <c:if test="${not empty error}">
            <p class="error-msg"><c:out value="${error}"/></p>
        </c:if>

        <c:if test="${not empty param.msg}">
            <p class="success-msg"><c:out value="${param.msg}"/></p>
        </c:if>

        <form action="login" method="post">
            <label for="email">Correo Electrónico:</label>
            <input type="email" name="email" id="email" placeholder="ejemplo@untec.cl" required>
            
            <label for="password">Contraseña:</label>
            <input type="password" name="password" id="password" required>
            
            <button type="submit">Ingresar al Sistema</button>
        </form>

        <div class="footer-links">
            ¿No tienes cuenta? <a href="perfil.jsp">Regístrate aquí</a>
        </div>
    </div>

</body>
</html>