
USE cafeteria_waste_management;

-- TABLE 11: PROCUREMENT
CREATE TABLE IF NOT EXISTS procurement (
    procurement_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_id INT NOT NULL,
    purchase_date DATE NOT NULL,
    invoice_number VARCHAR(50) UNIQUE,
    procurement_status ENUM(
        'Pending',
        'Ordered',
        'Received',
        'Cancelled'
    ) DEFAULT 'Pending',
    total_amount DECIMAL(12,2) DEFAULT 0,

    CONSTRAINT fk_procurement_supplier
    FOREIGN KEY (supplier_id)
    REFERENCES suppliers(supplier_id)
);

-- TABLE 12: PROCUREMENT ITEMS
CREATE TABLE IF NOT EXISTS procurement_items (
    procurement_item_id INT AUTO_INCREMENT PRIMARY KEY,
    procurement_id INT NOT NULL,
    ingredient_id INT NOT NULL,
    quantity DECIMAL(10,2) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_procurementitem_order
    FOREIGN KEY (procurement_id)
    REFERENCES procurement(procurement_id),

    CONSTRAINT fk_procurementitem_ingredient
    FOREIGN KEY (ingredient_id)
    REFERENCES ingredients(ingredient_id),

    CONSTRAINT chk_purchase_quantity
    CHECK (quantity > 0),

    CONSTRAINT chk_purchase_price
    CHECK (unit_price >= 0)
);

-- TABLE 13: FOOD PREPARATION
CREATE TABLE IF NOT EXISTS food_preparation (
    preparation_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    food_id INT NOT NULL,
    prepared_quantity DECIMAL(10,2) NOT NULL,
    preparation_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    prepared_by VARCHAR(100),

    CONSTRAINT fk_preparation_session
    FOREIGN KEY (session_id)
    REFERENCES meal_sessions(session_id),

    CONSTRAINT fk_preparation_food
    FOREIGN KEY (food_id)
    REFERENCES food_items(food_id),

    CONSTRAINT chk_prepared_quantity
    CHECK (prepared_quantity > 0)
);

-- TABLE 14: CONSUMPTION
CREATE TABLE IF NOT EXISTS consumption (
    consumption_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    food_id INT NOT NULL,
    quantity_served DECIMAL(10,2) NOT NULL,
    quantity_consumed DECIMAL(10,2) NOT NULL,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_consumption_session
    FOREIGN KEY (session_id)
    REFERENCES meal_sessions(session_id),

    CONSTRAINT fk_consumption_food
    FOREIGN KEY (food_id)
    REFERENCES food_items(food_id),

    CONSTRAINT chk_served_quantity
    CHECK (quantity_served >= 0),

    CONSTRAINT chk_consumed_quantity
    CHECK (
        quantity_consumed >= 0
        AND quantity_consumed <= quantity_served
    )
);

-- TABLE 15: FOOD WASTE
CREATE TABLE IF NOT EXISTS food_waste (
    waste_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    food_id INT NOT NULL,
    waste_quantity DECIMAL(10,2) NOT NULL,
    waste_stage ENUM(
        'Preparation',
        'Serving',
        'Post-Consumption'
    ) NOT NULL,
    waste_reason VARCHAR(255),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_waste_session
    FOREIGN KEY (session_id)
    REFERENCES meal_sessions(session_id),

    CONSTRAINT fk_waste_food
    FOREIGN KEY (food_id)
    REFERENCES food_items(food_id),

    CONSTRAINT chk_waste_quantity
    CHECK (waste_quantity > 0)
);

-- VERIFY ALL TABLES
SHOW TABLES;
