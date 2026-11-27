-- UNIVERSITY CAFETERIA FOOD DEMAND
-- AND WASTE MANAGEMENT SYSTEM

-- DATABASE SETUP
CREATE DATABASE IF NOT EXISTS cafeteria_waste_management;

USE cafeteria_waste_management;

-- TABLE 1: STUDENTS
CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- TABLE 2: MEAL SESSIONS
CREATE TABLE IF NOT EXISTS meal_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    session_date DATE NOT NULL,
    meal_type ENUM('Breakfast', 'Lunch', 'Dinner') NOT NULL,
    expected_students INT DEFAULT 0,
    UNIQUE(session_date, meal_type)
);

-- TABLE 3: FOOD ITEMS
CREATE TABLE IF NOT EXISTS food_items (
    food_id INT AUTO_INCREMENT PRIMARY KEY,
    food_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    is_vegetarian BOOLEAN DEFAULT TRUE
);

-- TABLE 4: INGREDIENTS
CREATE TABLE IF NOT EXISTS ingredients (
    ingredient_id INT AUTO_INCREMENT PRIMARY KEY,
    ingredient_name VARCHAR(100) NOT NULL UNIQUE,
    unit VARCHAR(30) NOT NULL,
    reorder_level DECIMAL(10,2) DEFAULT 0
);

-- TABLE 5: SUPPLIERS
CREATE TABLE IF NOT EXISTS suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255)
);

-- VERIFY TABLES
SHOW TABLES;