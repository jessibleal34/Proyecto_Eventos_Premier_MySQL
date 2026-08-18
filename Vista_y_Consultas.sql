-- RESERVAR ENTRE DOS FECHAS 
SELECT *
FROM reservas
WHERE fecha_inicio BETWEEN
'2026-08-01'
AND
'2026-08-31 23:59:59';

-- SALON CON CAPACIDAD MAYOR A 

SELECT *
FROM salones
WHERE capacidad > 50
AND estado = 'Disponible';

-- CLIENTES CORPORARTIVOS CON MAS DE TRES RESERVAS
SELECT
    c.id_cliente,
    c.nombre_completo,
    COUNT(r.id_reserva) AS cantidad_reservas
FROM clientes c
JOIN reservas r
    ON c.id_cliente = r.id_cliente
WHERE c.tipo_cliente = 'Corporativo'
GROUP BY
    c.id_cliente,
    c.nombre_completo
HAVING COUNT(r.id_reserva) > 3;


-- VISTAS 
-- 

CREATE VIEW vista_resumen_reservas AS
SELECT
    r.id_reserva,
    c.nombre_completo AS cliente,
    s.nombre_salon AS salon,
    r.fecha_inicio,
    r.fecha_fin,
    r.valor_total AS total,
    r.estado
FROM reservas r
JOIN clientes c
    ON r.id_cliente = c.id_cliente
JOIN salones s
    ON r.id_salon = s.id_salon;
    
    SELECT * FROM vista_resumen_reservas;
