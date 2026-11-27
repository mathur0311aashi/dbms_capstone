
USE cafeteria_waste_management;

-- 1. STUDENTS
INSERT IGNORE INTO students
(student_name, email, department)
VALUES
('Aarav Sharma', 'aarav@gmail.com', 'CSE'),
('Priya Verma', 'priya@gmail.com', 'ECE'),
('Rahul Singh', 'rahul@gmail.com', 'CSE'),
('Ananya Gupta', 'ananya@gmail.com', 'IT'),
('Rohan Mehta', 'rohan@gmail.com', 'ME'),
('Sneha Kapoor', 'sneha@gmail.com', 'CSE'),
('Karan Malhotra', 'karan@gmail.com', 'ECE'),
('Ishita Jain', 'ishita@gmail.com', 'IT'),
('Aditya Rao', 'aditya@gmail.com', 'CSE'),
('Neha Yadav', 'neha@gmail.com', 'ME');

-- 2. MEAL SESSIONS
INSERT IGNORE INTO meal_sessions
(session_date, meal_type, expected_students)
VALUES
('2026-11-19', 'Breakfast', 80),
('2026-11-19', 'Lunch', 150),
('2026-11-19', 'Dinner', 100),
('2026-11-20', 'Breakfast', 90),
('2026-11-20', 'Lunch', 160),
('2026-11-20', 'Dinner', 110);

-- 3. FOOD ITEMS
INSERT IGNORE INTO food_items
(food_name, category, price, is_vegetarian)
VALUES
('Aloo Paratha', 'Breakfast', 40, TRUE),
('Poha', 'Breakfast', 30, TRUE),
('Idli Sambhar', 'Breakfast', 35, TRUE),
('Veg Thali', 'Lunch', 80, TRUE),
('Rajma Rice', 'Lunch', 60, TRUE),
('Paneer Curry', 'Lunch', 90, TRUE),
('Dal Roti', 'Dinner', 55, TRUE),
('Fried Rice', 'Dinner', 65, TRUE),
('Chicken Curry', 'Dinner', 100, FALSE),
('Curd Rice', 'Dinner', 45, TRUE);

-- 4. INGREDIENTS
INSERT IGNORE INTO ingredients
(ingredient_name, unit, reorder_level)
VALUES
('Rice', 'kg', 20),
('Wheat Flour', 'kg', 15),
('Potato', 'kg', 10),
('Onion', 'kg', 10),
('Tomato', 'kg', 10),
('Milk', 'litre', 15),
('Paneer', 'kg', 5),
('Cooking Oil', 'litre', 10),
('Lentils', 'kg', 10),
('Salt', 'kg', 3);

-- 5. SUPPLIERS
INSERT INTO suppliers
(supplier_name, contact_person, phone, email, address)
SELECT 'Fresh Farms Supplies', 'Amit Kumar',
'9876543210', 'freshfarms@example.com', 'Sohna, Haryana'
WHERE NOT EXISTS (
    SELECT 1 FROM suppliers
    WHERE supplier_name = 'Fresh Farms Supplies'
);

INSERT INTO suppliers
(supplier_name, contact_person, phone, email, address)
SELECT 'Daily Dairy Products', 'Rakesh Sharma',
'9876543211', 'dailydairy@example.com', 'Gurugram, Haryana'
WHERE NOT EXISTS (
    SELECT 1 FROM suppliers
    WHERE supplier_name = 'Daily Dairy Products'
);

INSERT INTO suppliers
(supplier_name, contact_person, phone, email, address)
SELECT 'Green Vegetable Mart', 'Suresh Verma',
'9876543212', 'greenmart@example.com', 'Sohna, Haryana'
WHERE NOT EXISTS (
    SELECT 1 FROM suppliers
    WHERE supplier_name = 'Green Vegetable Mart'
);

INSERT INTO suppliers
(supplier_name, contact_person, phone, email, address)
SELECT 'Grain House', 'Vikas Gupta',
'9876543213', 'grainhouse@example.com', 'Delhi, India'
WHERE NOT EXISTS (
    SELECT 1 FROM suppliers
    WHERE supplier_name = 'Grain House'
);

INSERT INTO suppliers
(supplier_name, contact_person, phone, email, address)
SELECT 'Kitchen Essentials', 'Manoj Singh',
'9876543214', 'kitchen@example.com', 'Gurugram, Haryana'
WHERE NOT EXISTS (
    SELECT 1 FROM suppliers
    WHERE supplier_name = 'Kitchen Essentials'
);

USE cafeteria_waste_management;

SELECT COUNT(*) AS total_students FROM students;

SELECT COUNT(*) AS total_meal_sessions FROM meal_sessions;

SELECT COUNT(*) AS total_food_items FROM food_items;

SELECT COUNT(*) AS total_ingredients FROM ingredients;

SELECT COUNT(*) AS total_suppliers FROM suppliers;