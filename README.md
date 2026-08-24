## E-Commerce Sales Analysis – Brazilian E-Commerce Dataset

##  Project Overview

This project analyzes a Brazilian e-commerce dataset using **MySQL, SQL, and Power BI** to understand sales performance, customer behavior, order trends, product performance, seller performance, payment patterns, and customer reviews.

The project involved importing and preparing multiple related datasets, performing SQL-based analysis, and creating an interactive **Power BI dashboard** to present key business insights through visualizations and KPIs.

---

##  Business Objective

The main objective of this project is to analyze e-commerce data and generate actionable insights related to:

- Sales and revenue performance
- Order trends
- Product and category performance
- Seller performance
- Customer purchasing behavior
- Payment methods
- Customer reviews and satisfaction
- Overall business performance

---

##  Dataset

The project uses the **Brazilian E-Commerce Public Dataset by Olist**, consisting of multiple interconnected datasets.

### Tables Used

- `customers` – Customer information and location
- `geolocation` – Brazilian ZIP code and geographic information
- `order_items` – Products included in each order
- `order_payments` – Payment information for orders
- `order_reviews` – Customer review and rating information
- `orders` – Order status and order timestamps
- `products` – Product details and dimensions
- `sellers` – Seller information and location
- `product_category_name_translation` – Product category name translations

---

##  Tools & Technologies

- **MySQL**
- **SQL**
- **Power BI**
- **Power Query**
- **DAX**
- **CSV datasets**
- **Data Cleaning**
- **Data Transformation**
- **Data Analysis**
- **Data Visualization**
- **Relational Database Concepts**

---

## Project Workflow

### 1. Data Import & Preparation

- Imported multiple CSV datasets into MySQL.
- Created separate tables for each dataset.
- Assigned appropriate data types to columns.
- Checked record counts and data consistency.
- Identified relationships between datasets.
- Prepared the data for analysis.

### 2. SQL Data Analysis

Performed SQL analysis using:

- `SELECT`
- `WHERE`
- `GROUP BY`
- `ORDER BY`
- Aggregate functions
- `INNER JOIN`
- `LEFT JOIN`
- Subqueries
- `CASE` statements
- Common Table Expressions (CTEs)
- Window functions
- Date-based analysis
- Ranking and comparative analysis

Analyzed:

- Sales
- Orders
- Products
- Customers
- Sellers
- Payments
- Reviews
- Product categories

### 3. Power BI Dashboard

Created an interactive **Power BI dashboard** to transform the analyzed data into meaningful business insights.

The dashboard included:

- KPI cards
- Sales and revenue analysis
- Order analysis
- Product and category performance
- Seller performance
- Customer analysis
- Payment method analysis
- Review and rating analysis
- Interactive filters and slicers
- Charts and visual comparisons

### 4. Business Insights

Used SQL analysis and Power BI visualizations to identify trends, compare performance, and support data-driven business decisions.

---

##  Key Analysis Areas

### Sales & Orders

- Analyzed order volume and sales values.
- Examined order trends.
- Evaluated overall e-commerce performance.

### Product & Category Analysis

- Analyzed product-level performance.
- Compared product categories.
- Identified high-performing products and categories.

### Seller Analysis

- Compared sellers based on order-related metrics.
- Analyzed seller performance.
- Identified better-performing sellers.

### Customer Analysis

- Analyzed customer information.
- Studied customer purchasing behavior.
- Examined customer distribution and order patterns.

### Payment Analysis

- Analyzed different payment methods.
- Compared payment values.
- Identified customer payment preferences.

### Review Analysis

- Analyzed customer review scores.
- Evaluated customer satisfaction.
- Identified potential areas for improvement.

---

##  Power BI Dashboard

The Power BI dashboard provides an interactive view of overall e-commerce performance.

Users can explore the data using different filters and slicers to analyze:

- Revenue
- Orders
- Products
- Customers
- Sellers
- Categories
- Payment methods
- Customer reviews

---

##  Business Insights

The analysis can help businesses:

- Identify high-performing products and categories.
- Understand customer purchasing patterns.
- Compare seller performance.
- Monitor payment preferences.
- Evaluate customer satisfaction.
- Identify sales trends and performance gaps.
- Support data-driven e-commerce decision-making.

---

##  Skills Demonstrated

- SQL
- MySQL
- Power BI
- Power Query
- DAX
- Data Cleaning
- Data Transformation
- Data Modeling
- Data Visualization
- Exploratory Data Analysis
- Relational Database Analysis
- Business Analysis
- Business Intelligence
- Data Interpretation
- Analytical Thinking

---
##  Project Structure

```text
E-Commerce-SQL-PowerBI-Analysis/
│
|-- Screenshots/
|   |-- Average_customer_spend_dax.png
|   |-- Category_revenue_%.png
|   |-- Category_review_rankn_dax.png
|   |-- Customer_analysis.png
|   |-- Customer_order_frequency_Dax.png
|   |-- Customer_satisfaction&Reviews.png
|   |-- Ecommerce_performance_dashboard.png
|   |-- Executive_overview.png
|   |-- Late_delivery_rate_dax.png
|   |-- Positive_review_rate_dax.png
|   |-- Products&Sales_analysis.png
|   |-- Repeat_customers_dax.png
|   |-- Review_category_dax.png
|   |-- Seller&Logistics_analysis.png
|   |-- average_delivery_days_dax.png
|   |-- avg_orders_per_cutomer_dax.png
|   |-- one_time_customer_dax.png
|
├── Ecommerce_dataset/
│   ├── customers.csv
│   ├── geolocation.csv
│   ├── order_items.csv
│   ├── order_payments.csv
│   ├── order_reviews.csv
│   ├── orders.csv
│   ├── products.csv
│   ├── sellers.csv
│   └── product_category_name_translation.csv
│
├── SQL_script_docs/
│   └── SQL_Ecommerce_data_analysis.sql 
│     └──
|         |-- sql_Advanced_Analysis.sql
|         |-- sql_Customer_Satisfaction_Analysis.sql
|         |-- sql_Delivery&Logistic_ Analysis.sql
|         |-- sql_Exploratory_ Analysis_Sales Performance.sql
|         |-- sql_Payment&Revenue_Analysis,.sql
|         |-- sql_Product&Category_Performance _Analysis.sql
|         |-- sql_Seller_Performance_Analysis.sql
|         |-- sql_customer_analysis.sql
|         |-- sql_data-audit_analysis.sql
|
|    └── SQL_ views_ceation
|         |-- sql_views.sql
|
|    └── Table_Creation
|        |-- sql_category_translation_table.sql
|        |-- sql_customers_table.sql
|        |-- sql_geolocation_table.sql
|        |-- sql_orderitems_table.sql
|        |-- sql_orders_table.sql
|        |-- sql_payments_table.sql
|        |-- sql_products_table.sql
|        |-- sql_review_table.sql
|        |-- sql_sellers_table.sql
|           
|        
└──  .gitignore
|
|
└── Project_Report.pdf1.pdf     
|   
|
├
└── ecommerce_dashboard.pbix
|
│
└── README.md
```

Author

Vikas Gaikwad

Data Analyst | Business Analyst

