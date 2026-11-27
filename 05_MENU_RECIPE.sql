
USE cafeteria_waste_management;

-- TABLE 6: MENUS
INSERT INTO menus (session_id, menu_name)
SELECT ms.session_id,
       CONCAT(ms.meal_type, ' Special Menu')
FROM meal_sessions ms
WHERE NOT EXISTS (
    SELECT 1 FROM menus m
    WHERE m.session_id = ms.session_id
);

-- TABLE 7: MENU ITEMS
INSERT INTO menu_items (menu_id, food_id, planned_quantity)
SELECT m.menu_id, f.food_id, 80
FROM menus m
JOIN meal_sessions ms ON m.session_id = ms.session_id
JOIN food_items f
ON (
    (ms.meal_type = 'Breakfast'
     AND f.food_name IN ('Aloo Paratha', 'Poha', 'Idli Sambhar'))
 OR (ms.meal_type = 'Lunch'
     AND f.food_name IN ('Veg Thali', 'Rajma Rice', 'Paneer Curry'))
 OR (ms.meal_type = 'Dinner'
     AND f.food_name IN ('Dal Roti', 'Fried Rice', 'Chicken Curry', 'Curd Rice'))
)
WHERE NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.menu_id = m.menu_id
      AND mi.food_id = f.food_id
);

-- TABLE 8: FOOD ITEM INGREDIENTS
INSERT INTO food_item_ingredients
(food_id, ingredient_id, quantity_required)
SELECT f.food_id, i.ingredient_id, 0.10
FROM food_items f
JOIN ingredients i
ON (
    (f.food_name = 'Aloo Paratha'
     AND i.ingredient_name IN ('Wheat Flour', 'Potato', 'Cooking Oil'))
 OR (f.food_name = 'Poha'
     AND i.ingredient_name IN ('Rice', 'Onion', 'Cooking Oil'))
 OR (f.food_name = 'Idli Sambhar'
     AND i.ingredient_name IN ('Rice', 'Lentils', 'Salt'))
 OR (f.food_name = 'Veg Thali'
     AND i.ingredient_name IN ('Rice', 'Wheat Flour', 'Lentils'))
 OR (f.food_name = 'Rajma Rice'
     AND i.ingredient_name IN ('Rice', 'Onion', 'Tomato'))
 OR (f.food_name = 'Paneer Curry'
     AND i.ingredient_name IN ('Paneer', 'Tomato', 'Cooking Oil'))
 OR (f.food_name = 'Dal Roti'
     AND i.ingredient_name IN ('Wheat Flour', 'Lentils', 'Salt'))
 OR (f.food_name = 'Fried Rice'
     AND i.ingredient_name IN ('Rice', 'Onion', 'Cooking Oil'))
 OR (f.food_name = 'Chicken Curry'
     AND i.ingredient_name IN ('Onion', 'Tomato', 'Cooking Oil'))
 OR (f.food_name = 'Curd Rice'
     AND i.ingredient_name IN ('Rice', 'Milk', 'Salt'))
)
WHERE NOT EXISTS (
    SELECT 1 FROM food_item_ingredients fi
    WHERE fi.food_id = f.food_id
      AND fi.ingredient_id = i.ingredient_id
);

-- TABLE 9: MEAL PARTICIPATION
INSERT INTO meal_participation
(student_id, session_id, participation_status)
SELECT s.student_id, ms.session_id, 'Registered'
FROM students s
CROSS JOIN meal_sessions ms
WHERE ms.session_date = '2026-11-19'
  AND ms.meal_type = 'Lunch'
  AND NOT EXISTS (
      SELECT 1 FROM meal_participation mp
      WHERE mp.student_id = s.student_id
        AND mp.session_id = ms.session_id
  );

-- TABLE 10: INVENTORY
INSERT INTO inventory (ingredient_id, quantity_on_hand)
SELECT ingredient_id,
    CASE ingredient_name
        WHEN 'Rice' THEN 100
        WHEN 'Wheat Flour' THEN 80
        WHEN 'Potato' THEN 50
        WHEN 'Onion' THEN 40
        WHEN 'Tomato' THEN 35
        WHEN 'Milk' THEN 60
        WHEN 'Paneer' THEN 20
        WHEN 'Cooking Oil' THEN 30
        WHEN 'Lentils' THEN 45
        WHEN 'Salt' THEN 15
        ELSE 10
    END
FROM ingredients i
WHERE NOT EXISTS (
    SELECT 1 FROM inventory inv
    WHERE inv.ingredient_id = i.ingredient_id
);

-- VERIFY THE FIVE TABLES
SELECT COUNT(*) AS total_menus FROM menus;
SELECT COUNT(*) AS total_menu_items FROM menu_items;
SELECT COUNT(*) AS total_recipes FROM food_item_ingredients;
SELECT COUNT(*) AS total_participation FROM meal_participation;
SELECT COUNT(*) AS total_inventory_records FROM inventory;
