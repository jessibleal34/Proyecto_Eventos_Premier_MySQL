
-- 1 Calcular total reservas

DELIMITER $$

CREATE FUNCTION calcular_total_reserva(
    p_precio_hora DECIMAL(10,2),
    p_horas DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
NO SQL
BEGIN

    RETURN p_precio_hora * p_horas * 1.19;

END $$

DELIMITER ;

SELECT calcular_total_reserva(100000, 4);

--  2 verificar dispononibilidad

DELIMITER $$

CREATE FUNCTION verificar_disponibilidad(
    p_salon_id INT,
    p_fecha_inicio DATETIME,
    p_fecha_fin DATETIME
)
RETURNS TINYINT
READS SQL DATA
BEGIN

    DECLARE v_reservas INT;

    SELECT COUNT(*)
    INTO v_reservas
    FROM reservas
    WHERE id_salon = p_salon_id
      AND estado = 'Activa'
      AND p_fecha_inicio < fecha_fin
      AND p_fecha_fin > fecha_inicio;

    IF v_reservas = 0 THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;

END $$

DELIMITER ;

-- probar disponibilidad 
SELECT verificar_disponibilidad(
    1,
    '2026-08-25 08:00:00',
    '2026-08-25 12:00:00'
);