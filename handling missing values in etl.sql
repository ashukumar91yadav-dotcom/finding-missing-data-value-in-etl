use pw_skills;

CREATE TABLE customers (
    Customer_ID INT,
    Name VARCHAR(50),
    City VARCHAR(50),
    Monthly_Sales INT,
    Income INT,
    Region VARCHAR(20)
);
INSERT INTO customers VALUES
(101, 'Rahul Mehta', 'Mumbai', 12000, 65000, 'West'),
(104, 'Neha Singh', 'Delhi', NULL, NULL, 'North'),
(102, 'Anjali Rao', 'Bengaluru', NULL, NULL, 'South'),
(105, 'Amit Verma', 'Pune', 18000, 58000, NULL),
(107, 'Pooja Das', 'Kolkata', 14000, NULL, 'East'),
(103, 'Suresh Iyer', 'Chennai', 15000, 72000, 'South'),
(106, 'Karan Shah', 'Ahmedabad', NULL, 61000, 'West'),
(108, 'Riya Kapoor', 'Jaipur', 16000, 69000, 'North');

-- Q8. Listwise Deletion (Remove rows where Region is missing)
-- Identify affected rows:
SELECT * FROM customers
WHERE Region IS NULL;

set sql_safe_updates=0;
 -- Delete them:
DELETE FROM customers
WHERE Region IS NULL;

-- Show dataset after deletion:
SELECT * FROM customers;

-- Count records lost:
SELECT COUNT(*) AS Records_Lost
FROM customers
WHERE Region IS NULL;

-- Q9. Forward Fill for Monthly_Sales
SELECT Customer_ID, Monthly_Sales FROM customers;

-- Forward Fill using window function:
SELECT 
    Customer_ID,
    Monthly_Sales,
    COALESCE(
        Monthly_Sales,
        LAST_VALUE(Monthly_Sales) OVER (
            ORDER BY Customer_ID
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        )
    ) AS Filled_Monthly_Sales
FROM customers;

-- Q10. Flag Missing Income
-- Create flag column:
ALTER TABLE customers
ADD Income_Missing_Flag INT;

-- Update flag values:
UPDATE customers
SET Income_Missing_Flag = 
    CASE 
        WHEN Income IS NULL THEN 1
        ELSE 0
    END;

-- Show updated table:
SELECT * FROM customers;

-- Count customers with missing income:
SELECT COUNT(*) AS Missing_Income_Count
FROM customers
WHERE Income IS NULL;

