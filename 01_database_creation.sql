CREATE DATABASE IF NOT EXISTS expense_tracker_db;

USE expense_tracker_db;

CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS expenses (
    expense_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    type ENUM('income', 'expense') NOT NULL,
    category_id INT,
    expense_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

-- Insert Default Categories

INSERT INTO categories (category_name)
SELECT new_categories.category_name
FROM (
    SELECT 'Food' AS category_name
    UNION ALL SELECT 'Shopping'
    UNION ALL SELECT 'Transport'
    UNION ALL SELECT 'Bills'
    UNION ALL SELECT 'Salary'
    UNION ALL SELECT 'Entertainment'
    UNION ALL SELECT 'Health'
    UNION ALL SELECT 'Other'
) AS new_categories
WHERE NOT EXISTS (
    SELECT 1
    FROM categories
    WHERE categories.category_name = new_categories.category_name
);
