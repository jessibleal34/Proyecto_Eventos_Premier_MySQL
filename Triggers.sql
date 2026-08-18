-
--  1 CUANDO SE REGISTRE UNA NUEVA RESERVA
DELIMITER $$

CREATE TRIGGER actualizar_estado_salon_trigger
AFTER INSERT
ON reservas
FOR EACH ROW
BEGIN

    UPDATE salones
    SET estado = 'Ocupado'
    WHERE id_salon = NEW.id_salon;

END $$

DELIMITER ;

-- 2 LIBERAR SALON CUANDO SE RREGISTRE UNA NUEVA RESERVA

DELIMITER $$

CREATE TRIGGER liberar_salon_trigger
AFTER DELETE
ON reservas
FOR EACH ROW
BEGIN

    UPDATE salones
    SET estado = 'Disponible'
    WHERE id_salon = OLD.id_salon;

END $$

DELIMITER ;

-- 3 AUDITORIA DE PRECIOS CUANDO ALGUINE CAMBIA EL VALOR DEL SALON
DELIMITER $$

CREATE TRIGGER auditoria_precios_trigger
AFTER UPDATE
ON salones
FOR EACH ROW
BEGIN

    IF OLD.precio_hora <> NEW.precio_hora THEN

        INSERT INTO auditoria_precios
        (
            id_salon,
            usuario,
            fecha_cambio,
            valor_anterior,
            valor_nuevo
        )
        VALUES
        (
            NEW.id_salon,
            USER(),
            NOW(),
            OLD.precio_hora,
            NEW.precio_hora
        );

    END IF;

END $$

DELIMITER ;

-- comprobar

SELECT * FROM auditoria_precios;

UPDATE salones
SET precio_hora = 180000
WHERE id_salon = 1;




