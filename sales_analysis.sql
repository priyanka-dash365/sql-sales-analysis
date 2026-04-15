-- Sales Data Analysis Project

-- Step 1: Create Table
CREATE TABLE sales (
    id INT PRIMARY KEY,
    date DATE,
    product VARCHAR(50),
    category VARCHAR(50),
    region VARCHAR(50),
    quantity INT,
    price INT
);

-- Step 2: Insert Data
INSERT INTO sales VALUES
(1,'2024-01-01','Laptop','Electronics','North',2,50000),
(2,'2024-01-02','Mobile','Electronics','South',3,20000),
(3,'2024-01-03','Tablet','Electronics','East',1,15000),
(4,'2024-01-04','Laptop','Electronics','West',1,50000),
(5,'2024-01-05','Mobile','Electronics','North',2,20000),
(6,'2024-01-06','Headphones','Accessories','South',5,2000),
(7,'2024-01-07','Keyboard','Accessories','East',4,1500),
(8,'2024-01-08','Mouse','Accessories','West',6,800),
(9,'2024-01-09','Monitor','Electronics','North',2,12000),
(10,'2024-01-10','Printer','Electronics','South',1,10000);

-- Step 3: Total Sales
SELECT SUM(quantity * price) AS total_sales FROM sales;

-- Step 4: Top Selling Product
SELECT product, SUM(quantity * price) AS revenue
FROM sales
GROUP BY product
ORDER BY revenue DESC;

-- Step 5: Region-wise Sales
SELECT region, SUM(quantity * price) AS revenue
FROM sales
GROUP BY region;

-- Step 6: Category-wise Sales
SELECT category, SUM(quantity * price) AS revenue
FROM sales
GROUP BY category;

-- Step 7: Highest Single Order
SELECT * FROM sales
ORDER BY (quantity * price) DESC
LIMIT 1;