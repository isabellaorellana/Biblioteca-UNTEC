<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>UNTEC - ${libro.titulo}</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary: #2c3e50;
            --secondary: #34495e;
            --accent: #3498db;
            --success: #27ae60;
            --light: #f4f7f6;
            --white: #ffffff;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--light);
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .card-detalle {
            background: var(--white);
            max-width: 900px;
            width: 90%;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            display: flex;
            overflow: hidden;
            animation: fadeIn 0.5s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .portada-container {
            flex: 1;
            background: #222;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .portada-container img {
            max-width: 100%;
            height: auto;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.5);
        }

        .info-container {
            flex: 1.5;
            padding: 40px;
            display: flex;
            flex-direction: column;
        }

        h1 { color: var(--primary); margin: 0 0 10px 0; font-size: 2em; }
        h3 { color: var(--secondary); margin: 0 0 20px 0; font-weight: 400; }

        .meta-info {
            background: #f9f9f9;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 25px;
            font-size: 0.9em;
        }

        .meta-info p { margin: 5px 0; color: #666; }

        .sinopsis-texto {
            line-height: 1.8;
            color: #444;
            text-align: justify;
            margin-bottom: 30px;
            flex-grow: 1;
        }

        .btn-group {
            display: flex;
            gap: 15px;
        }

        .btn {
            padding: 12px 25px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: all 0.3s;
            text-align: center;
        }

        .btn-volver {
            background-color: #eee;
            color: var(--secondary);
        }

        .btn-volver:hover { background-color: #ddd; }

        .btn-prestamo {
            background-color: var(--success);
            color: white;
            flex-grow: 1;
        }

        .btn-prestamo:hover {
            background-color: #219150;
            transform: scale(1.02);
        }

        .badge-stock {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 15px;
            font-size: 0.8em;
            background: #d4edda;
            color: #155724;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

    <div class="card-detalle">
        <div class="portada-container">
            <c:choose>
                <c:when test="${not empty libro.portadaUrl}">
                    <img src="${libro.portadaUrl}" alt="Portada de ${libro.titulo}">
                </c:when>
                <c:otherwise>
                    <i class="fas fa-book" style="font-size: 150px; color: #444;"></i>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="info-container">
            <span class="badge-stock"><i class="fas fa-check"></i> Disponible: ${libro.stock} unidades</span>
            <h1>${libro.titulo}</h1>
            <h3>por ${libro.autor}</h3>

            <div class="meta-info">
                <p><strong><i class="fas fa-barcode"></i> ISBN:</strong> ${libro.isbn}</p>
                <p><strong><i class="fas fa-tag"></i> Categoría:</strong> Literatura General</p>
            </div>

            <div class="sinopsis-texto">
                <strong><i class="fas fa-align-left"></i> Sinopsis:</strong><br>
                ${libro.sinopsis}
            </div>

            <div class="btn-group">
                <a href="libros" class="btn btn-volver"><i class="fas fa-arrow-left"></i> Volver</a>
                
                <c:if test="${libro.stock > 0}">
                    <a href="prestamos?accion=solicitar&id=${libro.idLibro}" class="btn btn-prestamo">
                        <i class="fas fa-bookmark"></i> Solicitar Préstamo
                    </a>
                </c:if>
            </div>
        </div>
    </div>

</body>
</html>