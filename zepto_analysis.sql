-- =========================================
-- PROJECT: ZEPTO INVENTORY DATA ANALYSIS
-- TOOL: MYSQL
-- =========================================

-- 1. DATABASE AND TABLE CREATION
create database Zepto;

USE Zepto;

CREATE TABLE zepto (
    Category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp DECIMAL(10,2),
    discountPercent DECIMAL(5,2),
    availableQuantity INT,
    discountedSellingPrice DECIMAL(10,2),
    weightInGms INT,
    outOfStock BOOLEAN,
    quantity INT
);
-- Some Modification --
ALTER TABLE zepto
ADD COLUMN sku_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY;

ALTER TABLE zepto
MODIFY COLUMN outOfStock VARCHAR(10);


-- Data Exploration-- 

-- Count of all records--  
SELECT COUNT(*) from zepto;

-- Sample data -- 
SELECT * FROM zepto
LIMIT 10; 

-- NULL values --
SELECT * FROM zepto 
WHERE name IS NULL
OR
Category IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR
availableQuantity IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;


-- Different Kind of Product Categories --
SELECT DISTINCT Category
from zepto
ORDER BY Category;

-- product in stock and out of the stock--
SELECT outOfStock,COUNT(sku_Id)
FROM zepto
GROUP By outOfStock;  

-- product names present multiple time --
SELECT name,COUNT(*) AS number_of_SKUs
FROM zepto
GROUP BY name
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;

-- DATA CLEANING-- 

-- Product With Price Zero--
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedSellingPrice = 0;

-- Found the uncertain row--
DELETE FROM zepto 
WHERE mrp = 0 ;

--  Make Safe updates -- 
SET SQL_SAFE_UPDATES = 0;

-- Concert the currency type --
UPDATE zepto
SET mrp = mrp / 100.0,
discountedSellingPrice = discountedSellingPrice / 100.0; 

SELECT mrp ,discountedSellingPrice 
FROM zepto;

-- Business Insights related Questions --
-- Find out top 10  best -value products based on discount percent--
SELECT DISTINCT name ,mrp ,discountPercent
FROM zepto 
ORDER BY discountPercent DESC
LIMIT 10;    

-- What are the product with high mrp but outof stock--    
SELECT DISTINCT name , mrp 
FROM zepto
WHERE LOWER(TRIM(outOfStock)) = 'true'
AND mrp > 300
ORDER BY mrp DESC;

-- Find estimate revenue for each cahtegory --
SELECT category,
SUM(discountedSellingPrice * availableQuantity) AS total_Revenue
From zepto
GROUP BY category
ORDER BY total_Revenue;

-- Find all product where mrp > 500 and discount < 10%--
SELECT DISTINCT name, mrp
FROM zepto 
WHERE mrp > 500 AND discountPercent < 10 
ORDER BY mrp DESC;

-- Identify top 5 categories offering the highest avg discount percent --
SELECT Category ,
ROUND(AVG(discountPercent),2)AS Average_Discount
FROM zepto
GROUP BY Category
ORDER BY Average_Discount DESC
LIMIT 5;   

-- Find price per gram for product above 100gm and sort by best values--
SELECT DISTINCT name , mrp ,discountedSellingPrice,weightInGms,
ROUND(discountedSellingPrice / weightInGms,2) AS price_per_Gms
FROM zepto
WHERE weightInGms >= 100.0
ORDER BY price_per_Gms ASC;
  
-- Group the product into the category like medim ,low and bulk--
SELECT DISTINCT name,Category,weightInGms,
CASE WHEN weightInGms <= 100 then 'Low'
     WHEN weightInGms > 100 AND weightInGms <= 500 then 'Medium'
     ELSE 'bulk'
     END AS weight_Category
FROM zepto;

-- What is the total inventory weight per category--
SELECT Category,
SUM(weightInGms * availableQuantity) AS inv_wt
FROM zepto
GROUP BY Category
ORDER BY inv_wt DESC;
  