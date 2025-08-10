
-- Create Table
CREATE TABLE chocolate_sales (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    salesperson TEXT,
    country TEXT,
    product TEXT,
    date DATE,
    amount DECIMAL(10,2),
    boxes_shipped INTEGER
);

-- Insert Sample Data
INSERT INTO chocolate_sales (salesperson, country, product, date, amount, boxes_shipped) VALUES
('Alice', 'India', 'Dark Chocolate', '2024-01-15', 1200.50, 50),
('Bob', 'USA', 'Milk Chocolate', '2024-02-20', 950.00, 40),
('Charlie', 'UK', 'White Chocolate', '2024-03-05', 1450.75, 60),
('David', 'India', 'Dark Chocolate', '2024-04-10', 1600.00, 55),
('Emma', 'Canada', 'Milk Chocolate', '2024-05-15', 870.00, 38),
('Frank', 'India', 'White Chocolate', '2024-06-01', 1020.00, 42),
('Grace', 'USA', 'Dark Chocolate', '2024-07-22', 1780.25, 65),
('Hannah', 'UK', 'Milk Chocolate', '2024-08-14', 940.50, 37),
('Ian', 'India', 'White Chocolate', '2024-09-09', 1150.00, 48),
('Jack', 'Canada', 'Dark Chocolate', '2024-10-05', 1500.75, 58);

-- 1. View all sales
SELECT * FROM chocolate_sales;

-- 2. Sales from India
SELECT salesperson, product, amount
FROM chocolate_sales
WHERE country = 'India';

-- 3. Sort by highest sales
SELECT salesperson, amount
FROM chocolate_sales
ORDER BY amount DESC;

-- 4. Total sales by country
SELECT country, SUM(amount) AS total_sales
FROM chocolate_sales
GROUP BY country
ORDER BY total_sales DESC;

-- 5. Total boxes shipped by product
SELECT product, SUM(boxes_shipped) AS total_boxes
FROM chocolate_sales
GROUP BY product
ORDER BY total_boxes DESC;

-- 6. Sales above average
SELECT salesperson, amount
FROM chocolate_sales
WHERE amount > (SELECT AVG(amount) FROM chocolate_sales);

-- 7. Monthly sales summary (SQLite syntax)
SELECT strftime('%Y-%m', date) AS month, SUM(amount) AS total_sales
FROM chocolate_sales
GROUP BY month
ORDER BY month;

-- 8. View for top salespeople
CREATE VIEW top_salespeople AS
SELECT salesperson, SUM(amount) AS total_sales
FROM chocolate_sales
GROUP BY salesperson
ORDER BY total_sales DESC;

-- 9. Index for faster searches
CREATE INDEX idx_country ON chocolate_sales(country);
