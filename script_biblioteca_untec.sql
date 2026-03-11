-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         12.2.2-MariaDB - MariaDB Server
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.14.0.7165
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Volcando datos para la tabla untec_biblioteca.libros: ~4 rows (aproximadamente)
INSERT INTO `libros` (`id_libro`, `titulo`, `autor`, `isbn`, `stock`, `sinopsis`, `portada_url`) VALUES
	(1, 'Don Quijote de la Mancha', 'Miguel de Cervantes', '978-1234567', 7, 'Alonso Quijano es un hidalgo pobre que, tras leer obsesivamente libros de caballería, pierde el juicio y decide convertirse en caballero andante bajo el nombre de Don Quijote de la Mancha. Acompañado por su fiel escudero Sancho Panza, recorre España en busca de aventuras, transformando molinos en gigantes y ventas en castillos. Una obra maestra universal que explora la frontera entre la locura y la realidad, la justicia y los ideales.', 'https://images-na.ssl-images-amazon.com/images/I/61HOpyVqSeL.jpg'),
	(2, 'Cien años de soledad', 'Gabriel García Márquez', '978-7654321', 3, 'Muchos años después, frente al pelotón de fusilamiento, el coronel Aureliano Buendía había de recordar aquella tarde remota en que su padre lo llevó a conocer el hielo. Así comienza la epopeya de la familia Buendía en Macondo, un pueblo olvidado donde lo imposible es cotidiano y los milagros ocurren a la vuelta de la esquina. Entre guerras civiles, amores prohibidos y profecías gitanas, siete generaciones luchan contra un destino marcado por la soledad. ¿Podrán romper la maldición que los persigue antes de que el viento borre su historia para siempre? Sumérgete en la obra cumbre del Realismo Mágico.', 'https://resumen.club/wp-content/uploads/2019/08/cien-anos-de-soledad-371x500.jpg'),
	(3, 'Rayuela', 'Julio Cortázar', '978-1122334', 2, '¿Encontraría a la Maga? Con esta pregunta comienza un viaje alucinante por los puentes de París y las calles de Buenos Aires. Rayuela no es solo una novela, es un tablero de ajedrez donde tú eres quien mueve las piezas. Junto a Horacio Oliveira y el "Club de la Serpiente", te sumergirás en noches de jazz, alcohol y discusiones metafísicas que desafían toda lógica. ¿Te atreves a leerla de principio a fin o seguirás el tablero del autor saltando de capítulo en capítulo? Descubre por qué esta obra cambió la literatura para siempre y atrévete a perderte en el laberinto de Cortázar.', 'https://http2.mlstatic.com/D_NQ_NP_919486-MLA82459586057_022025-O.webp'),
	(9, 'Cadáver Exquisito', 'Agustina Bazterrica', '978-8420433424', 6, '¿Qué estarías dispuesto a comer para sobrevivir en un mundo sin animales? Tras la aparición de un virus letal que prohíbe el consumo de carne animal, la humanidad ha legalizado el <producto especial>: carne humana procesada. Marcos Tejo, un hombre que trabaja en un frigorífico estatal, se debate entre el asco por su oficio y la frialdad de una sociedad que ha normalizado lo impensable. Una novela brutal, perturbadora y adictiva que te hará cuestionar los límites de la moral y la verdadera naturaleza de nuestra civilización. ¿Somos humanos o solo carne?', 'https://www.penguinlibros.com/cl/3561948/cadaver-exquisito-mapa-de-las-lenguas.jpg');

-- Volcando datos para la tabla untec_biblioteca.prestamos: ~0 rows (aproximadamente)

-- Volcando datos para la tabla untec_biblioteca.usuarios: ~1 rows (aproximadamente)
INSERT INTO `usuarios` (`id_usuario`, `nombre`, `email`, `password`) VALUES
	(2, 'app_user', 'app_user@untec.cl', '123456');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
