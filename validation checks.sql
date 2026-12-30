-- Retail Sales Pre-Import Data Validation Checks

-- 1. Check for total row count and duplicate Order IDs
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT OrderID) AS unique_orders,
    COUNT(*) - COUNT(DISTINCT OrderID) AS duplicate_order_rows
FROM retail_sales_raw;

-- 2. Check for NULL or blank critical fields
SELECT 
    SUM(CASE WHEN OrderID IS NULL OR TRIM(OrderID) = '' THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN Region IS NULL OR TRIM(Region) = '' THEN 1 ELSE 0 END) AS missing_region,
    SUM(CASE WHEN ProductCategory IS NULL OR TRIM(ProductCategory) = '' THEN 1 ELSE 0 END) AS missing_category,
    SUM(CASE WHEN Revenue IS NULL THEN 1 ELSE 0 END) AS missing_revenue
FROM retail_sales_raw;

-- 3. Check for negative or zero quantities, prices, and revenue
SELECT 
    OrderID,
    OrderDate,
    Region,
    Quantity,
    UnitPrice,
    Revenue,
    Cost
FROM retail_sales_raw
WHERE Quantity <= 0 
   OR UnitPrice <= 0 
   OR Revenue < 0 
   OR Cost < 0;

-- 4. Validate Region standardization (spot typos or extra spaces)
SELECT 
    Region,
    COUNT(*) AS record_count
FROM retail_sales_raw
GROUP BY Region
ORDER BY record_count DESC;

-- 5. Verify date range and check for future dates
SELECT 
    MIN(OrderDate) AS earliest_order_date,
    MAX(OrderDate) AS latest_order_date,
    SUM(CASE WHEN OrderDate > CURRENT_DATE THEN 1 ELSE 0 END) AS future_dated_orders
FROM retail_sales_raw;

-- 6. Check for Revenue calculation mismatches (allow 0.01 rounding tolerance)
SELECT 
    OrderID,
    Quantity,
    UnitPrice,
    Revenue,
    ROUND(Quantity * UnitPrice, 2) AS expected_revenue
FROM retail_sales_raw
WHERE ABS(Revenue - (Quantity * UnitPrice)) > 0.01;
