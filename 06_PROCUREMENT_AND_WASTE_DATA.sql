
USE cafeteria_waste_management;

-- TABLE 11: PROCUREMENT
INSERT INTO procurement
(supplier_id, purchase_date, invoice_number,
 procurement_status, total_amount)
SELECT s.supplier_id, '2026-11-18',
       CONCAT('INV-CAF-', s.supplier_id),
       'Received', 5000.00
FROM suppliers s
WHERE NOT EXISTS (
    SELECT 1 FROM procurement p
    WHERE p.invoice_number =
          CONCAT('INV-CAF-', s.supplier_id)
);

-- TABLE 12: PROCUREMENT ITEMS
INSERT INTO procurement_items
(procurement_id, ingredient_id, quantity, unit_price)
SELECT p.procurement_id, i.ingredient_id,
       20.00, 50.00
FROM procurement p
JOIN ingredients i
WHERE p.invoice_number = 'INV-CAF-1'
  AND NOT EXISTS (
      SELECT 1 FROM procurement_items pi
      WHERE pi.procurement_id = p.procurement_id
        AND pi.ingredient_id = i.ingredient_id
  );

-- TABLE 13: FOOD PREPARATION
INSERT INTO food_preparation
(session_id, food_id, prepared_quantity, prepared_by)
SELECT mi.menu_id * 0 + ms.session_id,
       mi.food_id,
       mi.planned_quantity,
       'Cafeteria Kitchen Team'
FROM menus m
JOIN meal_sessions ms ON m.session_id = ms.session_id
JOIN menu_items mi ON mi.menu_id = m.menu_id
WHERE NOT EXISTS (
    SELECT 1 FROM food_preparation fp
    WHERE fp.session_id = ms.session_id
      AND fp.food_id = mi.food_id
);

-- TABLE 14: CONSUMPTION
INSERT INTO consumption
(session_id, food_id, quantity_served, quantity_consumed)
SELECT fp.session_id, fp.food_id,
       fp.prepared_quantity,
       ROUND(fp.prepared_quantity * 0.90, 2)
FROM food_preparation fp
WHERE NOT EXISTS (
    SELECT 1 FROM consumption c
    WHERE c.session_id = fp.session_id
      AND c.food_id = fp.food_id
);

-- TABLE 15: FOOD WASTE
INSERT INTO food_waste
(session_id, food_id, waste_quantity,
 waste_stage, waste_reason)
SELECT c.cafeteria_waste_managementsession_id, c.food_id,
       ROUND(c.quantity_served - c.quantity_consumed, 2),
       'Post-Consumption',
       'Leftover food after meal service'
FROM consumption c
WHERE c.quantity_served > c.quantity_consumed
  AND NOT EXISTS (
      SELECT 1 FROM food_waste fw
      WHERE fw.session_id = c.session_id
        AND fw.food_id = c.food_id
        AND fw.waste_stage = 'Post-Consumption'
  );

-- VERIFY FINAL FIVE TABLES
SELECT COUNT(*) AS total_procurement FROM procurement;
SELECT COUNT(*) AS total_procurement_items FROM procurement_items;
SELECT COUNT(*) AS total_preparations FROM food_preparation;
SELECT COUNT(*) AS total_consumption FROM consumption;
SELECT COUNT(*) AS total_food_waste FROM food_waste;
