-- ==================== 1. CREATE THE DATABASE ====================

-- Create the database only if it does not already exist
CREATE DATABASE IF NOT EXISTS moneytracker;
-- Select this database so all next queries run inside it
USE moneytracker;
-- Show the name of the database currently in use (to verify)
SELECT DATABASE();

-- Table categories: groups transactions (Food, Transport, ...)
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- unique id, generated automatically
    name VARCHAR(50) NOT NULL UNIQUE,    -- required, no duplicate names
    descriptions VARCHAR(255)            -- optional (can be NULL)
);

-- Table transactions: each row = one money operation
CREATE TABLE IF NOT EXISTS transictions (
    id INT AUTO_INCREMENT PRIMARY KEY,                  -- unique id, generated automatically
    amount DECIMAL(8, 2) NOT NULL CHECK(amount>0),      -- required, must be greater than 0
    descriptions VARCHAR(255) NOT NULL,                 -- required text
    type ENUM('income', 'expense') NOT NULL,            -- only these 2 values are accepted
    transiction_date DATE NOT NULL,                     -- date of the operation
    category_id INT NOT NULL,                           -- which category it belongs to
    CONSTRAINT fk_transictions_category
        FOREIGN KEY (category_id) REFERENCES categories(id)  -- must exist in categories.id
);

-- ==================== 2. INSERT DATA ====================

-- Insert the 6 categories (their ids become 1 to 6 in this order)
INSERT INTO categories (name, descriptions) VALUES
('Salary', 'job salary'),
('Food', 'Food expense'),
('Factories', 'Factories expense'),
('Inviste', 'inviste income'),
('Transport', 'transport expense'),
('Health', 'health expense');

-- Insert 30 transactions: (amount, description, type, date, category_id)
INSERT INTO transictions (amount, descriptions, type, transiction_date, category_id) VALUES
-- category 1 = Salary (income)
(300, 'Salaire septembre', 'income', '2026-09-01', 1),
(500, 'Salaire octobre', 'income', '2026-10-01', 1),
(200, 'Salaire novembre', 'income', '2026-11-01', 1),
(400, 'Salaire decembre', 'income', '2026-12-01', 1),
-- category 4 = Inviste (income)
(800, 'Dividendes actions', 'income', '2026-09-15', 4),
(1200, 'Profit vente crypto', 'income', '2026-10-18', 4),
(450, 'Interets livret epargne', 'income', '2026-11-20', 4),
(950, 'Gain investissement immobilier', 'income', '2026-12-10', 4),
-- category 2 = Food (expense)
(320, 'Courses Marjane', 'expense', '2026-09-04', 2),
(85, 'Cafe et croissants', 'expense', '2026-09-12', 2),
(410, 'Courses du mois', 'expense', '2026-09-22', 2),
(180, 'Restaurant avec amis', 'expense', '2026-10-11', 2),
(350, 'Courses Carrefour', 'expense', '2026-10-17', 2),
(120, 'Sandwich et jus', 'expense', '2026-11-05', 2),
(220, 'Courses marche', 'expense', '2026-12-05', 2),
-- category 3 = Factories (expense)
(275, 'Facture electricite septembre', 'expense', '2026-09-08', 3),
(140, 'Facture eau', 'expense', '2026-10-05', 3),
(300, 'Facture internet', 'expense', '2026-10-20', 3),
(290, 'Facture electricite novembre', 'expense', '2026-11-08', 3),
(160, 'Facture gaz', 'expense', '2026-12-03', 3),
-- category 5 = Transport (expense)
(150, 'Abonnement bus mensuel', 'expense', '2026-09-06', 5),
(120, 'Taxi aeroport', 'expense', '2026-10-08', 5),
(200, 'Essence voiture', 'expense', '2026-10-24', 5),
(600, 'Reparation voiture', 'expense', '2026-11-09', 5),
(130, 'Recharge carte transport', 'expense', '2026-12-08', 5),
-- category 6 = Health (expense)
(250, 'Consultation medecin', 'expense', '2026-09-14', 6),
(95, 'Pharmacie', 'expense', '2026-10-13', 6),
(750, 'Soins dentaires', 'expense', '2026-11-19', 6),
(500, 'Cleaners', 'expense', '2026-10-10', 6),
-- category 5 = Transport (expense)
(400, 'Coffre', 'expense', '2026-12-10', 5);

-- ==================== 3. UPDATE AND DELETE ====================

-- Change the amount of the transaction with id 4 to 99
UPDATE transictions SET amount = 99 WHERE id = 4;
-- Delete the transaction with id 1
DELETE FROM transictions WHERE id = 1;

-- ==================== 4. SEARCH AND FILTER ====================

-- Show all transactions
SELECT * FROM transictions;
-- Show only expenses
SELECT * FROM transictions WHERE type = 'expense';
-- Show only incomes
SELECT * FROM transictions WHERE type = 'income';
-- Show transactions with an amount greater than 500
SELECT * FROM transictions WHERE amount > 500;
-- Show transactions between two dates (both dates included)
SELECT * FROM transictions WHERE transiction_date BETWEEN '2026-10-01' AND '2026-10-31';
-- Show transactions of one category (1 = Salary)
SELECT * FROM transictions WHERE category_id = 1;
-- Show transactions whose description contains the word "octobre"
SELECT * FROM transictions WHERE descriptions LIKE '%octobre%';
-- Sort by date, oldest first
SELECT * FROM transictions ORDER BY transiction_date;
-- Sort by date, newest first
SELECT * FROM transictions ORDER BY transiction_date DESC;
-- Sort by amount, smallest first
SELECT * FROM transictions ORDER BY amount;
-- Sort by amount, biggest first
SELECT * FROM transictions ORDER BY amount DESC;
-- The 5 transactions with the highest amounts
SELECT * FROM transictions ORDER BY amount DESC LIMIT 5;
-- The last 10 recorded transactions (highest ids)
SELECT * FROM transictions ORDER BY id DESC LIMIT 10;

-- ==================== 5. STATISTICS ====================

-- Total of all incomes
SELECT SUM(amount) FROM transictions WHERE type = 'income';
-- Total of all expenses
SELECT SUM(amount) FROM transictions WHERE type = 'expense';
-- Current balance = total incomes - total expenses
-- (COALESCE gives 0 instead of NULL if there is no data)
SELECT
    (SELECT COALESCE(SUM(amount), 0) FROM transictions WHERE type = 'income') -
    (SELECT COALESCE(SUM(amount), 0) FROM transictions WHERE type = 'expense') AS solde;
-- Total number of transactions
SELECT COUNT(*) FROM transictions;
-- Average amount of expenses
SELECT AVG(amount) FROM transictions WHERE type = 'expense';
-- Highest expense
SELECT MAX(amount) FROM transictions WHERE type = 'expense';
-- Lowest expense
SELECT MIN(amount) FROM transictions WHERE type = 'expense';
-- Total expenses of month 11 (November)
SELECT SUM(amount) FROM transictions WHERE MONTH(transiction_date) = 11 AND type = 'expense';
-- Total incomes of month 11 (November)
SELECT SUM(amount) FROM transictions WHERE MONTH(transiction_date) = 11 AND type = 'income';

-- ==================== 6. BONUS: ADVANCED QUERIES ====================

-- Each transaction with its category name (JOIN), sorted by transaction id
SELECT transictions.*, categories.name AS category_name
FROM transictions
INNER JOIN categories ON transictions.category_id = categories.id ORDER BY transictions.id;

-- Same idea, shorter version (JOIN = INNER JOIN)
SELECT transictions.*,categories.name FROM transictions JOIN categories ON categories.id=transictions.category_id;

-- Number of transactions per category
SELECT categories.name AS Name , COUNT(transictions.id) FROM categories LEFT JOIN transictions ON categories.id=transictions.category_id GROUP BY Name;

-- Categories that have NO transactions
-- (LEFT JOIN keeps all categories, COUNT = 0 means no transaction)
SELECT categories.name AS Name , COUNT(transictions.id) FROM categories LEFT JOIN transictions ON categories.id=transictions.category_id GROUP BY Name HAVING COUNT(transictions.id)=0 ;

-- Total amount per category (incomes and expenses mixed)
SELECT categories.name AS name , SUM(transictions.amount) FROM categories  JOIN transictions ON
categories.id=transictions.category_id GROUP BY name;

-- SUM OF outcome: total expenses per category
SELECT categories.name AS name , SUM(transictions.amount) FROM categories JOIN transictions ON
categories.id=transictions.category_id AND transictions.type="expense" GROUP BY name;

-- SUM OF income categories: total incomes per category
SELECT categories.name AS name , SUM(transictions.amount) FROM categories JOIN transictions ON
categories.id=transictions.category_id AND transictions.type="income" GROUP BY name;

-- Categories whose total expenses reach 1000 or more
-- (HAVING filters after the SUM is calculated)
SELECT categories.name AS name , SUM(transictions.amount) AS expenseAmount FROM categories JOIN transictions ON
categories.id=transictions.category_id AND transictions.type="expense" GROUP BY name HAVING (expenseAmount>1000) ;
-- Month with the highest total expenses
SELECT MONTH(transiction_date) AS Mois, SUM(amount) AS total_depenses
FROM transictions
WHERE type = 'expense'
GROUP BY MONTH(transiction_date)
ORDER BY total_depenses DESC
LIMIT 1;
-- transictions are higer then avg
SELECT
    *
FROM transictions
WHERE type = 'expense' AND amount > (SELECT AVG(AMOUNT) FROM transictions WHERE type="expense");
-- Compare total expenses between two months (October vs November)
SELECT MONTH(transiction_date) AS Mois, SUM(amount) AS total_depenses
FROM transictions
WHERE type = 'expense' AND MONTH(transiction_date) IN (10, 11)
GROUP BY MONTH(transiction_date);