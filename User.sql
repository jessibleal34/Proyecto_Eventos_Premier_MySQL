
-- administrador
CREATE USER 'admin_eventos'@'localhost'
IDENTIFIED BY 'Admin123';


GRANT ALL PRIVILEGES
ON eventos_premier.*
TO 'admin_eventos'@'localhost';

SHOW GRANTS FOR 'admin_eventos'@'localhost';

-- consultor

CREATE USER 'consulta_eventos'@'localhost'
IDENTIFIED BY 'Consulta123';

GRANT SELECT
ON eventos_premier.*
TO 'consulta_eventos'@'localhost';

SHOW GRANTS FOR 'consulta_eventos'@'localhost';
