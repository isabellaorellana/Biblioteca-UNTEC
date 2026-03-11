<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registrar Libro - UNTEC</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f7f6; }
        .form-container { 
            background: white; 
            padding: 25px; 
            border-radius: 8px; 
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            max-width: 400px;
            margin: auto;
        }
        h1 { color: #333; text-align: center; }
        label { display: block; margin-top: 10px; color: #666; }
        input { 
            width: 100%; 
            padding: 8px; 
            margin-top: 5px; 
            border: 1px solid #ddd; 
            border-radius: 4px; 
            box-sizing: border-box; 
        }
        button { 
            width: 100%; 
            padding: 10px; 
            background-color: #28a745; 
            color: white; 
            border: none; 
            border-radius: 4px; 
            cursor: pointer; 
            margin-top: 20px;
            font-size: 16px;
        }
        button:hover { background-color: #218838; }
        .back-link { display: block; text-align: center; margin-top: 15px; text-decoration: none; color: #007bff; }
    </style>
</head>
<body>

    <div class="form-container">
    <h1>${libro != null ? 'Editar Libro' : 'Nuevo Libro'}</h1>
    
    <form action="libros" method="post">
        <input type="hidden" name="id" value="${libro != null ? libro.id : ''}">
        
        <label for="titulo">Título del Libro:</label>
        <input type="text" name="titulo" id="titulo" 
               value="${libro != null ? libro.titulo : ''}" required>
        
        <label for="autor">Autor:</label>
        <input type="text" name="autor" id="autor" 
               value="${libro != null ? libro.autor : ''}" required>
        
        <label for="isbn">ISBN:</label>
        <input type="text" name="isbn" id="isbn" 
               value="${libro != null ? libro.isbn : ''}" required>
        
        <label for="stock">Cantidad en Stock:</label>
        <input type="number" name="stock" id="stock" min="0" 
               value="${libro != null ? libro.stock : '1'}" required>
        
        <button type="submit">${libro != null ? 'Actualizar' : 'Guardar'} en Biblioteca</button>
    </form>
    
    <a href="libros?accion=listar" class="back-link">← Volver al Catálogo</a>
</div>