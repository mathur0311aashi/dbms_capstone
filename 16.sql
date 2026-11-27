USE cafeteria_waste_management;

UPDATE inventory
SET quantity_on_hand = quantity_on_hand + 10
WHERE ingredient_id = 1;


SELECT *
FROM inventory
WHERE ingredient_id = 1;