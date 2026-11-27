USE cafeteria_waste_management;

START TRANSACTION;

SELECT *
FROM inventory
WHERE ingredient_id = 1
FOR UPDATE;


COMMIT;