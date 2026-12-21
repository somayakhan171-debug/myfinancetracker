USE expense_tracker_db;

-- 1. Expense List
SELECT
    e.expense_id,
    e.title,
    e.amount,
    e.type,
    c.category_name,
    e.expense_date
FROM expenses e
LEFT JOIN categories c
    ON e.category_id = c.category_id
ORDER BY e.expense_date DESC;


-- 2. Dashboard

SELECT
    COALESCE(
        SUM(CASE
            WHEN type = 'income' THEN amount
            ELSE 0
        END), 0
    ) AS total_income,

    COALESCE(
        SUM(CASE
            WHEN type = 'expense' THEN amount
            ELSE 0
        END), 0
    ) AS total_expenses,

    COALESCE(
        SUM(CASE
            WHEN type = 'income' THEN amount
            WHEN type = 'expense' THEN -amount
            ELSE 0
        END), 0
    ) AS balance

FROM expenses;


-- 3. Create Expense
INSERT INTO expenses
(title, amount, type, category_id, expense_date)
SELECT 'Coffee', 3000.00, 'expense', 1, '2026-11-24'
WHERE NOT EXISTS (
    SELECT 1 FROM expenses
    WHERE title = 'Coffee'
      AND amount = 3000.00
      AND type = 'expense'
      AND category_id = 1
      AND expense_date = '2026-11-24'
);


-- 4. Date Filter
SELECT
    e.expense_id,
    e.title,
    e.amount,
    e.type,
    c.category_name,
    e.expense_date
FROM expenses e
LEFT JOIN categories c
    ON e.category_id = c.category_id
WHERE e.expense_date BETWEEN '2026-11-20' AND '2026-11-24'
ORDER BY e.expense_date DESC;


-- 5. Category Filter
SELECT
    e.expense_id,
    e.title,
    e.amount,
    e.type,
    c.category_name,
    e.expense_date
FROM expenses e
LEFT JOIN categories c
    ON e.category_id = c.category_id
WHERE c.category_name = 'Food'
ORDER BY e.expense_date DESC;


-- 6. Search Filter
SELECT
    e.expense_id,
    e.title,
    e.amount,
    e.type,
    c.category_name,
    e.expense_date
FROM expenses e
LEFT JOIN categories c
    ON e.category_id = c.category_id
WHERE e.title LIKE '%Shopping%'
ORDER BY e.expense_date DESC;

