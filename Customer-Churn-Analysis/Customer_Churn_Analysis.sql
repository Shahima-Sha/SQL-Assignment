USE ecomm;
SET SQL_SAFE_UPDATES = 0;

-- Impute mean: WarehouseToHome
SET @avg_warehouse = (SELECT ROUND(AVG(WarehouseToHome)) FROM customer_churn);
UPDATE customer_churn SET WarehouseToHome = @avg_warehouse
WHERE WarehouseToHome IS NULL;

-- Impute mean: HourSpendOnApp
SET @avg_hours = (SELECT ROUND(AVG(HourSpendOnApp)) FROM customer_churn);
UPDATE customer_churn SET HourSpendOnApp = @avg_hours
WHERE HourSpendOnApp IS NULL;

-- Impute mean: OrderAmountHikeFromlastYear
SET @avg_hike = (SELECT ROUND(AVG(OrderAmountHikeFromlastYear)) FROM customer_churn);
UPDATE customer_churn SET OrderAmountHikeFromlastYear = @avg_hike
WHERE OrderAmountHikeFromlastYear IS NULL;

-- Impute mean: DaySinceLastOrder
SET @avg_days = (SELECT ROUND(AVG(DaySinceLastOrder)) FROM customer_churn);
UPDATE customer_churn SET DaySinceLastOrder = @avg_days
WHERE DaySinceLastOrder IS NULL;

SELECT @avg_warehouse, @avg_hours, @avg_hike, @avg_days;
-- Impute mode: Tenure
SET @mode_tenure = (SELECT Tenure FROM customer_churn
    WHERE Tenure IS NOT NULL
    GROUP BY Tenure ORDER BY COUNT(*) DESC LIMIT 1);
UPDATE customer_churn SET Tenure = @mode_tenure
WHERE Tenure IS NULL;

-- Impute mode: CouponUsed
SET @mode_coupon = (SELECT CouponUsed FROM customer_churn
    WHERE CouponUsed IS NOT NULL
    GROUP BY CouponUsed ORDER BY COUNT(*) DESC LIMIT 1);
UPDATE customer_churn SET CouponUsed = @mode_coupon
WHERE CouponUsed IS NULL;

-- Impute mode: OrderCount
SET @mode_order = (SELECT OrderCount FROM customer_churn
    WHERE OrderCount IS NOT NULL
    GROUP BY OrderCount ORDER BY COUNT(*) DESC LIMIT 1);
UPDATE customer_churn SET OrderCount = @mode_order
WHERE OrderCount IS NULL;

SELECT @mode_tenure, @mode_coupon, @mode_order;

-- Handle outliers: WarehouseToHome > 100
SELECT CustomerID, WarehouseToHome FROM customer_churn
WHERE WarehouseToHome > 100;

DELETE FROM customer_churn WHERE WarehouseToHome > 100;

-- Replace 'Phone' with 'Mobile Phone'
UPDATE customer_churn SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';

-- Replace 'Mobile' with 'Mobile Phone'
UPDATE customer_churn SET PreferedOrderCat = 'Mobile Phone'
WHERE PreferedOrderCat = 'Mobile';

-- Standardize payment modes
UPDATE customer_churn SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';

UPDATE customer_churn SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';

-- Check the results
SELECT COUNT(*) AS TotalRows FROM customer_churn;
SELECT DISTINCT PreferredLoginDevice FROM customer_churn;
SELECT DISTINCT PreferedOrderCat FROM customer_churn;
SELECT DISTINCT PreferredPaymentMode FROM customer_churn;

-- Rename columns
ALTER TABLE customer_churn
    RENAME COLUMN PreferedOrderCat TO PreferredOrderCat,
    RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;

-- Create new columns
ALTER TABLE customer_churn
    ADD COLUMN ComplaintReceived VARCHAR(3),
    ADD COLUMN ChurnStatus VARCHAR(10);

UPDATE customer_churn
SET ComplaintReceived = IF(Complain = 1, 'Yes', 'No'),
    ChurnStatus = IF(Churn = 1, 'Churned', 'Active');

-- Drop old columns
ALTER TABLE customer_churn
    DROP COLUMN Churn,
    DROP COLUMN Complain;

-- Check the results
DESCRIBE customer_churn;
SELECT ChurnStatus, ComplaintReceived, COUNT(*) AS Customers
FROM customer_churn
GROUP BY ChurnStatus, ComplaintReceived;

-- Q1. Count of churned and active customers
SELECT ChurnStatus, COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY ChurnStatus;

-- Q2. Average tenure and total cashback of churned customers
SELECT ROUND(AVG(Tenure), 2) AS AverageTenure,
       SUM(CashbackAmount) AS TotalCashbackAmount
FROM customer_churn
WHERE ChurnStatus = 'Churned';

-- Q3. Percentage of churned customers who complained
SELECT ROUND(SUM(ComplaintReceived = 'Yes') * 100 / COUNT(*), 2)
       AS ChurnedComplainedPercentage
FROM customer_churn
WHERE ChurnStatus = 'Churned';

-- Q4. City tier with highest churned customers (Laptop & Accessory)
SELECT CityTier, COUNT(*) AS ChurnedCustomers
FROM customer_churn
WHERE ChurnStatus = 'Churned'
  AND PreferredOrderCat = 'Laptop & Accessory'
GROUP BY CityTier
ORDER BY ChurnedCustomers DESC
LIMIT 1;

-- Q5. Most preferred payment mode among active customers
SELECT PreferredPaymentMode, COUNT(*) AS CustomerCount
FROM customer_churn
WHERE ChurnStatus = 'Active'
GROUP BY PreferredPaymentMode
ORDER BY CustomerCount DESC
LIMIT 1;

-- Q6. Total order amount hike: single customers who use mobile phones for ordering
SELECT SUM(OrderAmountHikeFromlastYear) AS TotalOrderAmountHike
FROM customer_churn
WHERE MaritalStatus = 'Single'
  AND PreferredLoginDevice = 'Mobile Phone';
  
  -- Q7. Average number of devices registered among UPI customers
SELECT ROUND(AVG(NumberOfDeviceRegistered), 2) AS AverageDevicesRegistered
FROM customer_churn
WHERE PreferredPaymentMode = 'UPI';

-- Q8. City tier with the highest number of customers
SELECT CityTier, COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY CityTier
ORDER BY CustomerCount DESC
LIMIT 1;

-- Q9. Gender that utilized the highest number of coupons
SELECT Gender, SUM(CouponUsed) AS TotalCouponsUsed
FROM customer_churn
GROUP BY Gender
ORDER BY TotalCouponsUsed DESC
LIMIT 1;

-- Q10. Number of customers and maximum hours spent on app per order category
SELECT PreferredOrderCat,
       COUNT(*) AS CustomerCount,
       MAX(HoursSpentOnApp) AS MaxHoursSpentOnApp
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY CustomerCount DESC;

-- Q11. Total order count: credit card customers with maximum satisfaction score
SELECT SUM(OrderCount) AS TotalOrderCount
FROM customer_churn
WHERE PreferredPaymentMode = 'Credit Card'
  AND SatisfactionScore = (SELECT MAX(SatisfactionScore) FROM customer_churn);

-- Q12. Average satisfaction score of customers who complained
SELECT ROUND(AVG(SatisfactionScore), 2) AS AverageSatisfactionScore
FROM customer_churn
WHERE ComplaintReceived = 'Yes';

-- Q13. Preferred order category among customers who used more than 5 coupons
SELECT PreferredOrderCat, COUNT(*) AS CustomerCount
FROM customer_churn
WHERE CouponUsed > 5
GROUP BY PreferredOrderCat
ORDER BY CustomerCount DESC;

-- Q14. Top 3 order categories with the highest average cashback
SELECT PreferredOrderCat, ROUND(AVG(CashbackAmount), 2) AS AverageCashback
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY AVG(CashbackAmount) DESC
LIMIT 3;

-- Q15. Payment modes with average tenure of 10 months (rounded) and more than 500 orders
SELECT PreferredPaymentMode,
       ROUND(AVG(Tenure), 2) AS AverageTenure,
       SUM(OrderCount) AS TotalOrders
FROM customer_churn
GROUP BY PreferredPaymentMode
HAVING ROUND(AVG(Tenure)) = 10
   AND SUM(OrderCount) > 500;

-- Q16. Churn status breakdown for each distance category
SELECT
    CASE
        WHEN WarehouseToHome <= 5  THEN 'Very Close Distance'
        WHEN WarehouseToHome <= 10 THEN 'Close Distance'
        WHEN WarehouseToHome <= 15 THEN 'Moderate Distance'
        ELSE 'Far Distance'
    END AS DistanceCategory,
    ChurnStatus,
    COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY DistanceCategory, ChurnStatus
ORDER BY MIN(WarehouseToHome), ChurnStatus;

-- Q17. Order details: married, City Tier 1, order count above average
SELECT CustomerID, MaritalStatus, CityTier, PreferredOrderCat,
       PreferredPaymentMode, OrderCount, OrderAmountHikeFromlastYear,
       CouponUsed, DaySinceLastOrder, CashbackAmount
FROM customer_churn
WHERE MaritalStatus = 'Married'
  AND CityTier = 1
  AND OrderCount > (SELECT AVG(OrderCount) FROM customer_churn);

-- Q18 a). Create customer_returns table and insert data
DROP TABLE IF EXISTS customer_returns;
CREATE TABLE customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount INT,
    FOREIGN KEY (CustomerID) REFERENCES customer_churn(CustomerID)
);

INSERT INTO customer_returns (ReturnID, CustomerID, ReturnDate, RefundAmount) VALUES
    (1001, 50022, '2023-01-01', 2130),
    (1002, 50316, '2023-01-23', 2000),
    (1003, 51099, '2023-02-14', 2290),
    (1004, 52321, '2023-03-08', 2510),
    (1005, 52928, '2023-03-20', 3000),
    (1006, 53749, '2023-04-17', 1740),
    (1007, 54206, '2023-04-21', 3250),
    (1008, 54838, '2023-04-30', 1990);

SELECT * FROM customer_returns;

-- Q18 b). Return details with customer details: churned and complained
SELECT r.ReturnID, r.ReturnDate, r.RefundAmount, c.*
FROM customer_returns AS r
INNER JOIN customer_churn AS c ON r.CustomerID = c.CustomerID
WHERE c.ChurnStatus = 'Churned'
  AND c.ComplaintReceived = 'Yes';