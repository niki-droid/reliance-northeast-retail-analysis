-- ================================================
-- Reliance Footprint NE Region
-- January Retail Performance Benchmarking 2021-2023
-- ================================================

-- Q1: Year-wise January Sales Trend
-- Purpose: Understand whether overall January sales 
-- are growing or declining across 3 years
SELECT 
    ArtYr AS year,
    ROUND(SUM(`Sales Val.`), 2) AS total_sales,
    SUM(Quantity) AS total_quantity
FROM reliance_sales_ne
GROUP BY ArtYr
ORDER BY ArtYr;


-- Q2: Top 5 and Bottom 5 Stores by Total Sales
-- Purpose: Identify which stores drive revenue 
-- and which consistently underperform in January
-- Top 5
SELECT 
    `Store name` AS store_name,
    ROUND(SUM(`Sales Val.`), 2) AS total_sales
FROM reliance_sales_ne
GROUP BY `Store name`
ORDER BY total_sales DESC
LIMIT 5;

-- Bottom 5
SELECT 
    `Store name` AS store_name,
    ROUND(SUM(`Sales Val.`), 2) AS total_sales
FROM reliance_sales_ne
GROUP BY `Store name`
ORDER BY total_sales ASC
LIMIT 5;


-- Q3: Revenue Contribution by Product Segment
-- Purpose: Identify which segments dominate 
-- January revenue across all 3 years
SELECT 
    Segment,
    ROUND(SUM(`Sales Val.`), 2) AS total_sales,
    ROUND(SUM(`Sales Val.`) * 100 / 
        (SELECT SUM(`Sales Val.`) FROM reliance_sales_ne),2)
        AS revenue_percentage
FROM reliance_sales_ne
GROUP BY Segment
ORDER BY total_sales DESC;
-- Q4: Top 10 Brand Performance Across 3 Januaries
-- Purpose: Identify which top brands are growing,
-- declining, or stable year on year
SELECT 
    b.Brand,
    b.ArtYr AS year,
    ROUND(SUM(b.`Sales Val.`), 2) AS total_sales
FROM reliance_sales_ne b
INNER JOIN (
    SELECT Brand
    FROM reliance_sales_ne
    GROUP BY Brand
    ORDER BY SUM(`Sales Val.`) DESC
    LIMIT 10
) AS top_brands ON b.Brand = top_brands.Brand
GROUP BY b.Brand, b.ArtYr
ORDER BY b.Brand, b.ArtYr;
