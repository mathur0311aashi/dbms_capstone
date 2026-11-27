
USE cafeteria_waste_management;

-- TABLE 6: MENUS
CREATE TABLE IF NOT EXISTS menus (
    menu_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL UNIQUE,
    menu_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_menu_session
    FOREIGN KEY (session_id)
    REFERENCES meal_sessions(session_id)
);

-- TABLE 7: MENU ITEMS
CREATE TABLE IF NOT EXISTS menu_items (
    menu_id INT NOT NULL,
    food_id INT NOT NULL,
    planned_quantity DECIMAL(10,2) NOT NULL,
    
    PRIMARY KEY (menu_id, food_id),

    CONSTRAINT fk_menuitem_menu
    FOREIGN KEY (menu_id)
    REFERENCES menus(menu_id),

    CONSTRAINT fk_menuitem_food
    FOREIGN KEY (food_id)
    REFERENCES food_items(food_id)
);

-- TABLE 8: FOOD ITEM INGREDIENTS
CREATE TABLE IF NOT EXISTS food_item_ingredients (
    food_id INT NOT NULL,
    ingredient_id INT NOT NULL,
    quantity_required DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (food_id, ingredient_id),

    CONSTRAINT fk_recipe_food
    FOREIGN KEY (food_id)
    REFERENCES food_items(food_id),

    CONSTRAINT fk_recipe_ingredient
    FOREIGN KEY (ingredient_id)
    REFERENCES ingredients(ingredient_id)
);

-- TABLE 9: MEAL PARTICIPATION
CREATE TABLE IF NOT EXISTS meal_participation (
    participation_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    session_id INT NOT NULL,
    participation_status ENUM(
        'Registered',
        'Attended',
        'Cancelled',
        'Absent'
    ) DEFAULT 'Registered',
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_student_session
    UNIQUE (student_id, session_id),

    CONSTRAINT fk_participation_student
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),

    CONSTRAINT fk_participation_session
    FOREIGN KEY (session_id)
    REFERENCES meal_sessions(session_id)
);

-- TABLE 10: INVENTORY
CREATE TABLE IF NOT EXISTS inventory (
    ingredient_id INT PRIMARY KEY,
    quantity_on_hand DECIMAL(10,2) NOT NULL DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_inventory_ingredient
    FOREIGN KEY (ingredient_id)
    REFERENCES ingredients(ingredient_id)
);

-- VERIFY ALL TABLES
SHOW TABLES;
