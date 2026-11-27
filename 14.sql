USE cafeteria_waste_management;

SELECT * FROM inventory;


START TRANSACTION;

UPDATE inventory
SET quantity_on_hand = quantity_on_hand + 5
WHERE ingredient_id = 1;

SELECT * FROM inventory
WHERE ingredient_id = 1;

ROLLBACK;

SELECT * FROM inventory
WHERE ingredient_id = 1;


START TRANSACTION;

UPDATE inventory
SET quantity_on_hand = quantity_on_hand + 5
WHERE ingredient_id = 1;

SELECT * FROM inventory
WHERE ingredient_id = 1;

COMMIT;

SELECT * FROM inventory
WHERE ingredient_id = 1;