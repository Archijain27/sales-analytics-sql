# Northwind Sales Analytics — SQL Basics

## Project overview
This project uses the **Northwind sample database** to answer five sales and fulfillment questions using SQL joins and aggregate functions.

- Database: PostgreSQL
- Dataset: Northwind
- Main SQL concepts: `JOIN`, `GROUP BY`, `SUM`, `COUNT`, `AVG`, `ORDER BY`, `LIMIT`, `COALESCE`

## Questions answered
1. Top customers by revenue
2. Revenue by month
3. Best-selling product categories
4. Average shipping delay against required date
5. Orders by customer state/region

## Repository structure
```text
sales_analytics/
├── 01_basics.sql
└── README.md
```

## Dataset schema used

| Table | Purpose | Important columns |
|---|---|---|
| `customers` | Customer details | `customer_id`, `company_name`, `region`, `country` |
| `orders` | Order header and dates | `order_id`, `customer_id`, `order_date`, `required_date`, `shipped_date` |
| `order_details` | Items in each order | `order_id`, `product_id`, `unit_price`, `quantity`, `discount` |
| `products` | Product details | `product_id`, `category_id` |
| `categories` | Category names | `category_id`, `category_name` |

The uploaded file is a PostgreSQL dump containing these tables and data. Restore it into PostgreSQL before running `01_basics.sql`.

## Metric definitions
- **Revenue:** `unit_price * quantity * (1 - discount)`. Discounts are applied to each order line.
- **Top customers:** revenue is grouped by customer company name; the query returns the top 10.
- **Monthly revenue:** grouped by the month of `orders.order_date`.
- **Best-selling categories:** ranked by total quantity sold (`SUM(quantity)`), with category revenue also shown.
- **Shipping delay:** `shipped_date - required_date`, expressed in days. A positive value means shipped after the required date; a negative value means shipped early. Northwind does not provide a customer-delivered timestamp, so this is a shipping/fulfillment proxy rather than actual doorstep delivery delay.
- **Orders by state/region:** uses `customers.region`, which stores state/province information where available. `NULL` regions are grouped as `Not specified`; this dataset includes international regions, not only US states.

## Results

### 1. Top customers by revenue

| Customer | Orders | Revenue |
| --- | --- | --- |
| QUICK-Stop | 28 | 110277.31 |
| Ernst Handel | 30 | 104874.98 |
| Save-a-lot Markets | 31 | 104361.95 |
| Rattlesnake Canyon Grocery | 18 | 51097.80 |
| Hungry Owl All-Night Grocers | 19 | 49979.91 |
| Hanari Carnes | 14 | 32841.37 |
| Königlich Essen | 14 | 30908.38 |
| Folk och fä HB | 19 | 29567.56 |
| Mère Paillarde | 13 | 28872.19 |
| White Clover Markets | 14 | 27363.60 |

### 2. Revenue by month

| Month | Revenue |
| --- | --- |
| 1996-07 | 27,861.90 |
| 1996-08 | 25,485.28 |
| 1996-09 | 26,381.40 |
| 1996-10 | 37,515.72 |
| 1996-11 | 45,600.05 |
| 1996-12 | 45,239.63 |
| 1997-01 | 61,258.07 |
| 1997-02 | 38,483.63 |
| 1997-03 | 38,547.22 |
| 1997-04 | 53,032.95 |
| 1997-05 | 53,781.29 |
| 1997-06 | 36,362.80 |
| 1997-07 | 51,020.86 |
| 1997-08 | 47,287.67 |
| 1997-09 | 55,629.24 |
| 1997-10 | 66,749.23 |
| 1997-11 | 43,533.81 |
| 1997-12 | 71,398.43 |
| 1998-01 | 94,222.11 |
| 1998-02 | 99,415.29 |
| 1998-03 | 104,854.15 |
| 1998-04 | 123,798.68 |
| 1998-05 | 18,333.63 |

### 3. Best-selling categories

| Category | Units sold | Revenue |
| --- | --- | --- |
| Beverages | 9532 | 267868.18 |
| Dairy Products | 9149 | 234507.28 |
| Confections | 7906 | 167357.23 |
| Seafood | 7681 | 131261.74 |
| Condiments | 5298 | 106047.08 |
| Grains/Cereals | 4562 | 95744.59 |
| Meat/Poultry | 4199 | 163022.36 |
| Produce | 2990 | 99984.58 |

### 4. Average shipping delay

| Average delay (days) | Orders with both dates |
|---:|---:|
| -19.35 | 809 |

Interpretation: on average, orders were shipped about 19.35 days before their required date. This is the difference between the recorded shipping date and required date, not the time taken to reach the customer.

### 5. Orders by customer state/region

| Customer state/region | Orders |
| --- | --- |
| Not specified | 520 |
| SP | 49 |
| RJ | 34 |
| ID | 31 |
| OR | 28 |
| Co. Cork | 19 |
| WA | 19 |
| Táchira | 18 |
| NM | 18 |
| BC | 17 |
| Lara | 14 |
| Québec | 13 |
| Nueva Esparta | 12 |
| Isle of Wight | 10 |
| AK | 10 |
| WY | 9 |
| CA | 4 |
| MT | 3 |
| DF | 2 |

## How to run
1. Restore the uploaded PostgreSQL dump into a PostgreSQL database.
2. Connect to that database in pgAdmin, DBeaver, or `psql`.
3. Execute `01_basics.sql`.
4. Compare the returned rows with the result tables above.

## Notes
The SQL uses joins and aggregate functions for the five requested analyses. No window functions are used.
