-- BORDALAS · Caso 5: datos de prueba
-- Ejecutar después de crear.sql.
USE alquiler_bicicletas;

INSERT INTO estacion (id_estacion, nombre, direccion, capacidad) VALUES
(1, 'Centro', 'Plaza España 1', 20),
(2, 'Parque', 'Paseo del Parque 12', 15),
(3, 'Norte', 'Avenida Norte 45', 12);

INSERT INTO bicicleta (codigo, tipo, precio_hora, id_estacion) VALUES
('B001', 'paseo',    2.50, 1),
('B002', 'montaña',  3.50, 1),
('B003', 'eléctrica',5.00, 1),
('B004', 'paseo',    2.50, 1),
('B005', 'montaña',  3.50, 2),
('B006', 'eléctrica',5.00, 2),
('B007', 'paseo',    2.00, 2),
('B008', 'eléctrica',6.00, 2),
('B009', 'montaña',  3.00, 3),
('B010', 'paseo',    2.00, 3);

INSERT INTO cliente (id_cliente, dni, nombre, correo) VALUES
(1, '11111111A', 'Ana López',    'ana@example.com'),
(2, '22222222B', 'Luis Martín',  'luis@example.com'),
(3, '33333333C', 'Marta Ruiz',   'marta@example.com'),
(4, '44444444D', 'Pedro Gil',    'pedro@example.com'),
(5, '55555555E', 'Lucía Sanz',   'lucia@example.com'),
(6, '66666666F', 'Diego Pérez',  'diego@example.com'),
(7, '77777777G', 'Sara León',    'sara@example.com'),
(8, '88888888H', 'Pablo Mora',   'pablo@example.com');

INSERT INTO alquiler (id_alquiler, id_cliente, codigo, fecha, horas) VALUES
(1,  1, 'B003', '2026-11-01 09:00:00', 3),
(2,  1, 'B003', '2026-11-03 10:00:00', 2),
(3,  1, 'B006', '2026-11-05 11:00:00', 2),
(4,  2, 'B001', '2026-11-06 09:30:00', 4),
(5,  2, 'B002', '2026-11-07 10:30:00', 3),
(6,  3, 'B005', '2026-11-08 08:00:00', 5),
(7,  3, 'B006', '2026-11-09 12:00:00', 3),
(8,  4, 'B001', '2026-11-10 09:00:00', 5),
(9,  4, 'B003', '2026-11-11 10:00:00', 2),
(10, 4, 'B005', '2026-11-12 11:00:00', 3),
(11, 5, 'B002', '2026-11-13 09:00:00', 4),
(12, 5, 'B006', '2026-11-14 10:00:00', 2),
(13, 6, 'B001', '2026-11-15 09:00:00', 3),
(14, 6, 'B003', '2026-11-16 10:00:00', 4),
(15, 6, 'B006', '2026-11-17 11:00:00', 3),
(16, 7, 'B004', '2026-11-18 09:00:00', 5),
(17, 7, 'B005', '2026-11-19 10:00:00', 4),
(18, 7, 'B007', '2026-11-20 11:00:00', 3),
(19, 6, 'B008', '2026-11-21 09:00:00', 4),
(20, 6, 'B003', '2026-11-22 10:00:00', 3);

-- COMPROBACIÓN DE ERRORES (NO ejecutar junto con los INSERT correctos).
-- Descomenta y ejecuta SOLO este INSERT para comprobar la clave ajena.
-- INSERT INTO bicicleta (codigo, tipo, precio_hora, id_estacion)
-- VALUES ('B999', 'paseo', 2.00, 999);
-- Error devuelto por MariaDB: SQL Error [1452] [23000]: (conn=8) Cannot add or update a child row: a foreign key constraint fails (`alquiler_bicicletas`.`bicicleta`, CONSTRAINT `fk_bicicleta_estacion` FOREIGN KEY (`id_estacion`) REFERENCES `estacion` (`id_estacion`))

-- Descomenta y ejecuta SOLO este INSERT para comprobar el CHECK de horas.
-- INSERT INTO alquiler (id_alquiler, id_cliente, codigo, fecha, horas)
-- VALUES (99, 1, 'B001', '2026-11-23 10:00:00', 25);
-- Error devuelto por MariaDB: SQL Error [4025] [23000]: (conn=8) CONSTRAINT `ck_alquiler_horas` failed for `alquiler_bicicletas`.`alquiler`
