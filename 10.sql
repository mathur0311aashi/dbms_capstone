USE cafeteria_waste_management;

-- VIEW 1: Food Waste Summary

CREATE OR REPLACE VIEW vw_food_waste_summary AS
SELECT
    ms.session_date,
    ms.meal_type,
    fi.food_name,
    SUM(fw.waste_quantity) AS total_waste_quantity,
    COUNT(fw.waste_id) AS total_waste_records

FROM food_waste fw

INNER JOIN meal_sessions ms
ON fw.session_id = ms.session_id

INNER JOIN food_items fi
ON fw.food_id = fi.food_id

GROUP BY
    ms.session_date,
    ms.meal_type,
    fi.food_name;


 SELECT * FROM vw_food_waste_summary;


 USE cafeteria_waste_management;

-- VIEW 2: Meal Participation Summary

CREATE OR REPLACE VIEW vw_meal_participation_summary AS
SELECT
    ms.session_id,
    ms.session_date,
    ms.meal_type,

    SUM(CASE
        WHEN mp.participation_status IN ('Registered', 'Attended', 'Absent')
        THEN 1 ELSE 0
    END) AS total_registered,

    SUM(CASE
        WHEN mp.participation_status = 'Attended'
        THEN 1 ELSE 0
    END) AS total_attended,

    SUM(CASE
        WHEN mp.participation_status = 'Absent'
        THEN 1 ELSE 0
    END) AS total_absent

FROM meal_sessions ms

LEFT JOIN meal_participation mp
ON ms.session_id = mp.session_id

GROUP BY
    ms.session_id,
    ms.session_date,
    ms.meal_type;
SELECT * FROM vw_meal_participation_summary;
SELECT * FROM vw_meal_participation_summary;



USE cafeteria_waste_management;

-- VIEW 3: Food Consumption Summary

CREATE OR REPLACE VIEW vw_food_consumption_summary AS
SELECT
    fi.food_id,
    fi.food_name,
    fi.category,
    SUM(c.quantity_served) AS total_quantity_served,
    SUM(c.quantity_consumed) AS total_quantity_consumed,
    SUM(c.quantity_served - c.quantity_consumed) AS unconsumed_quantity

FROM food_items fi

INNER JOIN consumption c
ON fi.food_id = c.food_id

GROUP BY
    fi.food_id,
    fi.food_name,
    fi.category;

USE cafeteria_waste_management;

USE cafeteria_waste_management;

-- INDEX 2: Meal Participation Session Index

CREATE INDEX idx_participation_session
ON meal_participation(session_id);


SHOW INDEX FROM meal_participation;


SELECT *
FROM meal_participation
WHERE session_id = 1;


USE cafeteria_waste_management;

-- TRIGGER 1: Food Waste Validation

DELIMITER //

CREATE TRIGGER trg_validate_food_waste
BEFORE INSERT ON food_waste
FOR EACH ROW
BEGIN
    DECLARE v_prepared DECIMAL(10,2);
    DECLARE v_existing_waste DECIMAL(10,2);

    SELECT COALESCE(SUM(prepared_quantity), 0)
    INTO v_prepared
    FROM food_preparation
    WHERE session_id = NEW.session_id
      AND food_id = NEW.food_id;

    SELECT COALESCE(SUM(waste_quantity), 0)
    INTO v_existing_waste
    FROM food_waste
    WHERE session_id = NEW.session_id
      AND food_id = NEW.food_id;

    IF v_prepared = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No food preparation record found for this session and food item';
    ELSEIF v_existing_waste + NEW.waste_quantity > v_prepared THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Waste quantity cannot exceed prepared quantity';
    END IF;
END //

DELIMITER ;

SHOW TRIGGERS
WHERE `Trigger` = 'trg_validate_food_waste';

SHOW INDEX FROM meal_participation;

SHOW PROCEDURE STATUS
WHERE Db = 'cafeteria_waste_management';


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