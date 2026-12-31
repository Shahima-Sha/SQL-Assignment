# E-Commerce Customer Churn Analysis (MySQL)

A SQL project that cleans, transforms and analyses e-commerce customer data to understand why customers leave (churn).

## Tools

- MySQL 8.0
- MySQL Workbench

## Dataset

- Database: `ecomm`, table: `customer_churn`
- 5,630 customers and 20 columns, including tenure, city tier, payment mode, order category, satisfaction score, complaints and cashback
- The dataset was provided as part of my data analytics course

## Project Steps

### 1. Data Cleaning

- Filled missing values with the rounded mean: `WarehouseToHome`, `HourSpendOnApp`, `OrderAmountHikeFromlastYear`, `DaySinceLastOrder`
- Filled missing values with the mode: `Tenure`, `CouponUsed`, `OrderCount`
- Deleted 2 outlier rows where `WarehouseToHome` was above 100, leaving 5,628 customers
- Standardized inconsistent values, such as "Phone" to "Mobile Phone", "COD" to "Cash on Delivery" and "CC" to "Credit Card"

### 2. Data Transformation

- Renamed `PreferedOrderCat` to `PreferredOrderCat` and `HourSpendOnApp` to `HoursSpentOnApp`
- Created `ComplaintReceived` (Yes/No) and `ChurnStatus` (Churned/Active)
- Dropped the original `Churn` and `Complain` columns

### 3. Data Analysis

Answered 18 business questions and joined the customer data with a `customer_returns` table.

## Key Findings

| Finding | Result |
|---|---|
| Churned customers | 948 of 5,628 (16.8%) |
| Average tenure of churned customers | 3.18 months |
| Churned customers who had complained | 53.59% |
| Churn rate: complained vs. did not complain | 31.7% vs. 10.9% |
| Churn rate: more than 15 km from the warehouse | 21.0% |
| Most preferred payment mode among active customers | Debit Card (1,956) |
| City tier with the most customers | Tier 1 (3,666) |
| Order category with the highest average cashback | Others (304.45) |

**What this suggests**

- Customers who complained churned about three times as often as those who did not, so faster complaint handling could be a good place to start.
- Churned customers had a short average tenure, so the first few months may be important for retention.
- Customers living farther from the warehouse churned more often, so delivery experience is worth investigating.

## SQL Concepts Used

`SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`, aggregate functions, `CASE`, `IF`, subqueries, user variables, `INNER JOIN`, `UPDATE`, `DELETE`, `ALTER TABLE`, `CREATE TABLE`, primary and foreign keys

## How to Run

1. Load the dataset into MySQL to create the `ecomm` database.
2. Open `Customer_Churn_Analysis.sql` in MySQL Workbench.
3. Run the script once from top to bottom. To run it again, reload the dataset first, because the script renames and drops columns.

## Assumptions

- "Prefer mobile phones for ordering" was read as `PreferredLoginDevice = 'Mobile Phone'`.
- No payment mode has an average tenure of exactly 10 months, so the average was rounded to the nearest whole month.

## Author

**Shahima**

- GitHub: [Shahima-Sha](https://github.com/Shahima-Sha)
- LinkedIn: [shahima-changarath](https://www.linkedin.com/in/shahima-changarath-5b257844a)
