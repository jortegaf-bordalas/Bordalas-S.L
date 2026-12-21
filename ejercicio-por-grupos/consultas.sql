-- BORDALAS · Caso 5: Alquiler de bicicletas
-- Consultas comprobadas en MariaDB.
USE alquiler_bicicletas;

-- 1. Bicicletas de la estación Centro: código, tipo y precio por hora.
SELECT bicicleta.codigo, bicicleta.tipo, bicicleta.precio_hora
FROM bicicleta
INNER JOIN estacion
    ON bicicleta.id_estacion = estacion.id_estacion
WHERE estacion.nombre = 'Centro'
ORDER BY bicicleta.codigo;
-- Filas obtenidas: 4
-- Explicación: Une bicicleta con estación y filtra por el nombre Centro.

-- 2. Alquileres de Ana López: fecha, código, tipo y estación.
SELECT alquiler.fecha, bicicleta.codigo, bicicleta.tipo, estacion.nombre AS estacion
FROM alquiler
INNER JOIN cliente
    ON alquiler.id_cliente = cliente.id_cliente
INNER JOIN bicicleta
    ON alquiler.codigo = bicicleta.codigo
INNER JOIN estacion
    ON bicicleta.id_estacion = estacion.id_estacion
WHERE cliente.nombre = 'Ana López'
ORDER BY alquiler.fecha;
-- Filas obtenidas: 3
-- Explicación: Une las cuatro tablas para obtener los datos del alquiler, de la bicicleta y de su estación.

-- 3. Número de alquileres por tipo de bicicleta, de más a menos.
SELECT bicicleta.tipo, COUNT(*) AS numero_alquileres
FROM bicicleta
INNER JOIN alquiler
    ON bicicleta.codigo = alquiler.codigo
GROUP BY bicicleta.tipo
ORDER BY numero_alquileres DESC;
-- Filas obtenidas: 3
-- Explicación: Agrupa los alquileres por tipo y cuenta cuántos hay de cada uno.

-- 4. Total pagado por cliente; solo los que han pagado más de 30 euros.
SELECT cliente.nombre,
       ROUND(SUM(alquiler.horas * bicicleta.precio_hora), 2) AS total_pagado
FROM cliente
INNER JOIN alquiler
    ON cliente.id_cliente = alquiler.id_cliente
INNER JOIN bicicleta
    ON alquiler.codigo = bicicleta.codigo
GROUP BY cliente.id_cliente, cliente.nombre
HAVING SUM(alquiler.horas * bicicleta.precio_hora) > 30
ORDER BY total_pagado DESC;
-- Filas obtenidas: 5
-- Explicación: Multiplica las horas por el precio por hora, suma por cliente y filtra con HAVING.

-- 5. Todas las estaciones y el número de alquileres de sus bicicletas, también las que tienen 0.
SELECT estacion.nombre,
       COUNT(alquiler.id_alquiler) AS numero_alquileres
FROM estacion
LEFT JOIN bicicleta
    ON estacion.id_estacion = bicicleta.id_estacion
LEFT JOIN alquiler
    ON bicicleta.codigo = alquiler.codigo
GROUP BY estacion.id_estacion, estacion.nombre
ORDER BY estacion.nombre;
-- Filas obtenidas: 3
-- Explicación: Usa LEFT JOIN para conservar todas las estaciones aunque no tengan alquileres.

-- 6. Bicicletas que no se han alquilado nunca.
SELECT bicicleta.codigo, bicicleta.tipo
FROM bicicleta
LEFT JOIN alquiler
    ON bicicleta.codigo = alquiler.codigo
WHERE alquiler.id_alquiler IS NULL
ORDER BY bicicleta.codigo;
-- Filas obtenidas: 2
-- Explicación: LEFT JOIN conserva las bicicletas y IS NULL selecciona las que no tienen alquiler.

-- 7. Clientes que han alquilado alguna bicicleta eléctrica; cada cliente una sola vez.
SELECT DISTINCT cliente.nombre
FROM cliente
INNER JOIN alquiler
    ON cliente.id_cliente = alquiler.id_cliente
INNER JOIN bicicleta
    ON alquiler.codigo = bicicleta.codigo
WHERE bicicleta.tipo = 'eléctrica'
ORDER BY cliente.nombre;
-- Filas obtenidas: 5
-- Explicación: El JOIN puede repetir clientes; DISTINCT hace que cada cliente aparezca una sola vez.

-- 8. Bicicleta más alquilada: código, tipo y número de alquileres.
SELECT bicicleta.codigo, bicicleta.tipo,
       COUNT(alquiler.id_alquiler) AS numero_alquileres
FROM bicicleta
INNER JOIN alquiler
    ON bicicleta.codigo = alquiler.codigo
GROUP BY bicicleta.codigo, bicicleta.tipo
ORDER BY numero_alquileres DESC
LIMIT 1;
-- Filas obtenidas: 1
-- Explicación: Cuenta los alquileres por bicicleta, ordena de mayor a menor y muestra la primera. Si hay empate, LIMIT 1 muestra solo una de las empatadas; se puede ampliar la consulta para mostrar todos los empates.

-- 9. Repetir la pregunta 6 con GROUP BY y HAVING COUNT(...) = 0.
SELECT bicicleta.codigo, bicicleta.tipo
FROM bicicleta
LEFT JOIN alquiler
    ON bicicleta.codigo = alquiler.codigo
GROUP BY bicicleta.codigo, bicicleta.tipo
HAVING COUNT(alquiler.id_alquiler) = 0
ORDER BY bicicleta.codigo;
-- Filas obtenidas: 2
-- Explicación: Agrupa por bicicleta y deja las que tienen cero alquileres. Debe devolver las mismas bicicletas que la pregunta 6.
-- Devuelve el mismo resultado que la consulta 6.
-- Preferimos la consulta 6 porque es más sencilla de entender.

-- 10. Pregunta propia: clientes y cantidad de alquileres de bicicletas de montaña.
SELECT cliente.nombre, COUNT(*) AS alquileres_montana
FROM cliente
INNER JOIN alquiler
    ON cliente.id_cliente = alquiler.id_cliente
INNER JOIN bicicleta
    ON alquiler.codigo = bicicleta.codigo
WHERE bicicleta.tipo = 'montaña'
GROUP BY cliente.id_cliente, cliente.nombre
ORDER BY alquileres_montana DESC, cliente.nombre;
-- Filas obtenidas: 5
-- Explicación: Relaciona clientes, alquileres y bicicletas; filtra las de montaña y cuenta por cliente.

-- 11. Pregunta propia: todas las bicicletas y cuántas veces se han alquilado, incluidas las que tienen 0.
SELECT bicicleta.codigo, bicicleta.tipo,
       COUNT(alquiler.id_alquiler) AS numero_alquileres
FROM bicicleta
LEFT JOIN alquiler
    ON bicicleta.codigo = alquiler.codigo
GROUP BY bicicleta.codigo, bicicleta.tipo
ORDER BY bicicleta.codigo;
-- Filas obtenidas: 10
-- Explicación: LEFT JOIN permite mostrar también las bicicletas sin alquileres.

