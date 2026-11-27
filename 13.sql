USE cafeteria_waste_management;

DROP PROCEDURE IF EXISTS GetLowInventoryItems;

DELIMITER //

CREATE PROCEDURE GetLowInventoryItems()
BEGIN
    SELECT
        ing.ingredient_id,
        ing.ingredient_name,
        ing.unit,
        inv.quantity_on_hand,
        ing.reorder_level
    FROM inventory inv
    INNER JOIN ingredients ing
        ON inv.ingredient_id = ing.ingredient_id
    WHERE inv.quantity_on_hand <= ing.reorder_level
    ORDER BY inv.quantity_on_hand ASC;
END //

DELIMITER ;


CALL GetLowInventoryItems();


SHOW PROCEDURE STATUS
WHERE Db = 'cafeteria_waste_management';