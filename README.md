# Biblioteca Digital UNTEC - Sistema de Gestión

Plataforma web dinámica desarrollada en Java para la administración de un catálogo de libros, gestión de usuarios y préstamos bibliotecarios, estructurada bajo el patrón de arquitectura MVC.

## Stack Tecnológico

* **Backend:** Java 21+, Jakarta EE (Servlets 6.0+)
* **Frontend:** JSP, JSTL 3.0, CSS3
* **Persistencia:** JDBC puro, Patrón DAO
* **Base de Datos:** MariaDB, HeidiSQL
* **Servidor de Aplicaciones:** Apache Tomcat 11.0.x
* **Construcción:** Maven

## Funcionalidades del Sistema

* **Autenticación:** Sistema de acceso seguro para usuarios registrados mediante sesión.
* **Catálogo de Libros:** Visualización dinámica con detalles de Título, Autor, ISBN y Stock disponible.
* **Gestión de Préstamos:** Registro de solicitudes con actualización automática de inventario (decremento de stock).
* **Módulo de Devoluciones:** Liberación de libros y restauración automática de unidades al inventario general.

## Configuración y Despliegue

### 1. Preparación de la Base de Datos
Ejecutar el siguiente script para crear el esquema completo y cargar datos iniciales:

```sql
CREATE DATABASE IF NOT EXISTS untec_biblioteca;
USE untec_biblioteca;

-- Tabla de Usuarios
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL
);

-- Tabla de Libros (con control de inventario)
CREATE TABLE libros (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    autor VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    stock INT DEFAULT 0
);

-- Tabla de Préstamos
CREATE TABLE prestamos (
    id_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_libro INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
);

-- Carga de Datos Iniciales
INSERT INTO usuarios (nombre, email, password) VALUES ('app_user', 'app_user@untec.cl', '123456');

INSERT INTO libros (titulo, autor, isbn, stock) VALUES 
('Don Quijote de la Mancha', 'Miguel de Cervantes', '978-1234567', 5),
('Cien años de soledad', 'Gabriel García Márquez', '978-7654321', 3),
('Rayuela', 'Julio Cortázar', '978-1122334', 2),
('Cadáver Exquisito', 'Agustina Bazterrica', '978-8420433424', 6);

ALTER TABLE libros 
ADD COLUMN resena TEXT,
ADD COLUMN portada_url VARCHAR(255);


*Login: Utilice las credenciales por defecto (app_user@untec.cl / 123456).
*Préstamos: Al solicitar un libro, el stock se descuenta inmediatamente. Si el stock llega a 0, el sistema impedirá nuevas solicitudes de ese ejemplar.
*Persistencia: Todos los cambios son permanentes y se reflejan directamente en la base de datos MariaDB.
