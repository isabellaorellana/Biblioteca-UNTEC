<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:if test="${empty sessionScope.usuarioLogueado}">
    <c:redirect url="index.jsp" />
</c:if>

<html>
<head>
    <title>Biblioteca UNTEC - Catálogo</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary: #2c3e50;
            --secondary: #34495e;
            --accent: #3498db;
            --success: #27ae60;
            --danger: #e74c3c;
            --light: #ecf0f1;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            color: var(--primary);
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid var(--light);
            padding-bottom: 20px;
            margin-bottom: 30px;
        }

        h1 { margin: 0; font-size: 1.8em; color: var(--primary); }

        .user-info { font-size: 0.9em; display: flex; align-items: center; gap: 15px; }
        .user-info a { 
            text-decoration: none; 
            color: var(--accent); 
            font-weight: bold;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .btn-perfil { color: var(--secondary) !important; }
        .btn-perfil:hover { color: var(--accent) !important; }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th {
            background-color: var(--primary);
            color: white;
            text-align: left;
            padding: 15px;
            font-weight: 500;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid var(--light);
            transition: background 0.3s;
        }

        tr:hover td { background-color: #f9fbfd; }

        .link-detalle {
            text-decoration: none;
            color: var(--accent);
            font-weight: 600;
            display: block;
        }

        .link-detalle:hover { color: var(--primary); }

        .badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.8em;
            font-weight: bold;
        }
        .bg-ok { background: #d5f5e3; color: #1d8348; }
        .bg-low { background: #fcf3cf; color: #9a7d0a; }
        .bg-empty { background: #fdedec; color: #943126; }

        .btn-solicitar {
            background-color: var(--success);
            color: white;
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 0.85em;
            transition: transform 0.2s, background 0.3s;
            display: inline-block;
        }

        .btn-solicitar:hover {
            background-color: #219150;
            transform: translateY(-2px);
        }

        .alert {
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-weight: 500;
        }
        .alert-success { background: #d4edda; color: #155724; border-left: 5px solid #28a745; }
        .alert-error { background: #f8d7da; color: #721c24; border-left: 5px solid #dc3545; }
    </style>
</head>
<body>

    <div class="container">
        <header>
            <h1><i class="fas fa-book-reader"></i> Biblioteca UNTEC</h1>
            <div class="user-info">

                <span>Hola, <strong>${usuarioLogueado.nombre}</strong></span>
                
                <a href="perfil.jsp" class="btn-perfil">
                    <i class="fas fa-user-circle"></i> Mi Perfil
                </a>
                
                <a href="prestamos?accion=listar">
                    <i class="fas fa-list"></i> Mis Préstamos
                </a>
                
                <a href="logout" style="color: var(--danger);">
                    <i class="fas fa-sign-out-alt"></i> Salir
                </a>
            </div>
        </header>

        <c:if test="${not empty sessionScope.mensaje}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${sessionScope.mensaje}
            </div>
            <c:remove var="mensaje" scope="session" />
        </c:if>

        <c:if test="${not empty sessionScope.error}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-triangle"></i> ${sessionScope.error}
            </div>
            <c:remove var="error" scope="session" />
        </c:if>

        <table>
            <thead>
                <tr>
                    <th>Título del Libro</th>
                    <th>Autor</th>
                    <th>ISBN</th>
                    <th>Disponibilidad</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="l" items="${libros}">
                    <tr>
                        <td>
                            <a href="libros?accion=detalle&id=${l.idLibro}" class="link-detalle">
                                ${l.titulo}
                            </a>
                        </td>
                        <td>${l.autor}</td>
                        <td><code style="background: #eee; padding: 2px 5px; border-radius: 3px;">${l.isbn}</code></td>
                        <td>
                            <c:choose>
                                <c:when test="${l.stock > 3}">
                                    <span class="badge bg-ok">En Stock (${l.stock})</span>
                                </c:when>
                                <c:when test="${l.stock > 0}">
                                    <span class="badge bg-low">Últimas unidades (${l.stock})</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-empty">Agotado</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:if test="${l.stock > 0}">
                                <a href="prestamos?accion=solicitar&id=${l.idLibro}" 
                                   class="btn-solicitar"
                                   onclick="return confirm('¿Quieres solicitar el préstamo de este ejemplar?')">
                                   <i class="fas fa-hand-holding"></i> Solicitar
                                </a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

</body>
</html>