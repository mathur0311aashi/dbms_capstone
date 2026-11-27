USE cafeteria_waste_management;

CREATE ROLE IF NOT EXISTS 'cafeteria_viewer';

GRANT SELECT
ON cafeteria_waste_management.*
TO 'cafeteria_viewer';



CREATE USER IF NOT EXISTS
'cafeteria_readonly'@'localhost'
IDENTIFIED BY 'YourOwnStrongPassword#2026';

GRANT 'cafeteria_viewer'
TO 'cafeteria_readonly'@'localhost';

SET DEFAULT ROLE 'cafeteria_viewer'
TO 'cafeteria_readonly'@'localhost';



SHOW GRANTS FOR
'cafeteria_readonly'@'localhost';