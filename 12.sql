USE cafeteria_waste_management;

DROP PROCEDURE IF EXISTS GetMealConsumption;

DELIMITER //

CREATE PROCEDURE GetMealConsumption(IN p_session_id INT)
BEGIN
    SELECT
        ms.session_id,
        ms.session_date,
        ms.meal_type,
        fi.food_name,
        c.quantity_served,
        c.quantity_consumed,
        (c.quantity_served - c.quantity_consumed)
            AS unconsumed_quantity
    FROM consumption c
    INNER JOIN meal_sessions ms
        ON c.session_id = ms.session_id
    INNER JOIN food_items fi
        ON c.food_id = fi.food_id
    WHERE ms.session_id = p_session_id;
END //

DELIMITER ;


SHOW PROCEDURE STATUS
WHERE Db = 'cafeteria_waste_management';

CALL GetMealConsumption(1);