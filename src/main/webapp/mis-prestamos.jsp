<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mis Préstamos - UNTEC</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; background-color: #f4f7f6; }
        header { background: #007bff; color: white; padding: 1rem; text-align: center; }
        nav { background: #333; padding: 10px; text-align: center; }
        nav a { color: white; margin: 0 15px; text-decoration: none; font-weight: bold; }
        .container { padding: 40px; }
        table { width: 100%; border-collapse: collapse; background: white; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: left; }
        th { background-color: #007bff; color: white; }
        .btn-devolver { background-color: #dc3545; color: white; padding: 5px 10px; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>

<header>
    <h1>Mis Libros Prestados</h1>
</header>

<nav>
    <a href="libros">Volver al Catálogo</a>
    <a href="prestamos?accion=listar">Refrescar Mis Préstamos</a>
</nav>

<div class="container">
    <table>
        <thead>
            <tr>
                <th>Título</th>
                <th>Fecha de Préstamo</th>
                <th>Acción</th>
            </tr>
        </thead>
        <tbody>
           <c:forEach var="p" items="${misPrestamos}">
    <tr>
        <td>${p.tituloLibro}</td>
        <td>${p.fechaPrestamo}</td>
        
        <td>
            <a href="prestamos?accion=devolver&id=${p.idPrestamo}" class="btn-devolver" 
               onclick="return confirm('¿Quieres devolver este libro?')">
               Devolver
            </a>
        </td>
    </tr>
</c:forEach>
            s
            <c:if test="${empty misPrestamos}">
                <tr>
                    <td colspan="3" style="text-align:center;">No tienes libros solicitados actualmente.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

</body>
</html>