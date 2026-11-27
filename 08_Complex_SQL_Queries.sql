USE cafeteria_waste_management;

SELECT
    ms.session_id,
    ms.session_date,
    ms.meal_type,
    ms.expected_students,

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
    ms.meal_type,
    ms.expected_students

ORDER BY ms.session_date, ms.meal_type;

-- QUERY 2: Meal Participation Rate Report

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

    ROUND(
        100.0 * SUM(CASE
            WHEN mp.participation_status = 'Attended'
            THEN 1 ELSE 0
        END) /
        NULLIF(SUM(CASE
            WHEN mp.participation_status IN ('Registered', 'Attended', 'Absent')
            THEN 1 ELSE 0
        END), 0),
        2
    ) AS participation_percentage

FROM meal_sessions ms

LEFT JOIN meal_participation mp
ON ms.session_id = mp.session_id

GROUP BY
    ms.session_id,
    ms.session_date,
    ms.meal_type

ORDER BY ms.session_date, ms.meal_type;

-- QUERY 3: Most Consumed Food Items Report

SELECT
    fi.food_id,
    fi.food_name,
    fi.category,
    SUM(c.quantity_served) AS total_quantity_served,
    SUM(c.quantity_consumed) AS total_quantity_consumed,
    COUNT(DISTINCT c.session_id) AS total_meal_sessions

FROM food_items fi

INNER JOIN consumption c
ON fi.food_id = c.food_id

GROUP BY
    fi.food_id,
    fi.food_name,
    fi.category

ORDER BY total_quantity_consumed DESC;

-- QUERY 4: Food Waste Analysis Report

SELECT
    fi.food_id,
    fi.food_name,
    fi.category,
    SUM(fp.prepared_quantity) AS total_prepared,
    COALESCE(SUM(fw.waste_quantity), 0) AS total_waste,

    ROUND(
        COALESCE(SUM(fw.waste_quantity), 0) * 100.0 /
        NULLIF(SUM(fp.prepared_quantity), 0),
        2
    ) AS waste_percentage

FROM food_items fi

INNER JOIN food_preparation fp
ON fi.food_id = fp.food_id

LEFT JOIN food_waste fw
ON fp.session_id = fw.session_id
AND fp.food_id = fw.food_id

GROUP BY
    fi.food_id,
    fi.food_name,
    fi.category

ORDER BY waste_percentage DESC;

-- QUERY 5: Supplier-wise Procurement Analysis

SELECT
    s.supplier_id,
    s.supplier_name,
    COUNT(p.procurement_id) AS total_orders,
    COALESCE(SUM(p.total_amount), 0) AS total_purchase_amount

FROM suppliers s

LEFT JOIN procurement p
ON s.supplier_id = p.supplier_id

GROUP BY
    s.supplier_id,
    s.supplier_name

ORDER BY total_purchase_amount DESC;


-- QUERY 6: Low Inventory Alert Report

SELECT
    i.ingredient_id,
    ing.ingredient_name,
    ing.unit,
    i.quantity_on_hand,
    ing.reorder_level,

    (ing.reorder_level - i.quantity_on_hand) AS shortage_quantity

FROM inventory i

INNER JOIN ingredients ing
ON i.ingredient_id = ing.ingredient_id

WHERE i.quantity_on_hand <= ing.reorder_level

ORDER BY shortage_quantity DESC;

-- QUERY 7: Highest Food Waste Items Report

SELECT
    fi.food_id,
    fi.food_name,
    fi.category,
    COUNT(fw.waste_id) AS total_waste_records,
    SUM(fw.waste_quantity) AS total_waste_quantity

FROM food_items fi

INNER JOIN food_waste fw
ON fi.food_id = fw.food_id

GROUP BY
    fi.food_id,
    fi.food_name,
    fi.category

ORDER BY total_waste_quantity DESC;


-- QUERY 8: Meal-wise Consumption Report

SELECT
    ms.session_date,
    ms.meal_type,
    COUNT(DISTINCT c.food_id) AS total_food_items,
    SUM(c.quantity_served) AS total_quantity_served,
    SUM(c.quantity_consumed) AS total_quantity_consumed,

    SUM(c.quantity_served - c.quantity_consumed) AS unconsumed_quantity

FROM meal_sessions ms

INNER JOIN consumption c
ON ms.session_id = c.session_id

GROUP BY
    ms.session_date,
    ms.meal_type

ORDER BY
    ms.session_date,
    ms.meal_type;


-- QUERY 9: Student-wise Meal Participation Analysis

SELECT
    s.student_id,
    s.student_name,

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

FROM students s

LEFT JOIN meal_participation mp
ON s.student_id = mp.student_id

GROUP BY
    s.student_id,
    s.student_name

ORDER BY total_attended DESC;


-- QUERY 10: Monthly Food Waste Summary

SELECT
    DATE_FORMAT(ms.session_date, '%Y-%m') AS waste_month,
    COUNT(fw.waste_id) AS total_waste_records,
    SUM(fw.waste_quantity) AS total_waste_quantity,
    COUNT(DISTINCT fw.food_id) AS different_food_items_wasted

FROM food_waste fw

INNER JOIN meal_sessions ms
ON fw.session_id = ms.session_id

GROUP BY DATE_FORMAT(ms.session_date, '%Y-%m')

ORDER BY waste_month;