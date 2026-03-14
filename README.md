# E-Commerce Sales Analytics (MySQL)

This SQL project implements an E-commerce Sales Analytics database schema, seed data, and a suite of analytical queries designed to run in a MySQL environment. It models essential retail elements: Customers, Categories, Products, Orders, and Order Items.

---

## Project Structure

- **[schema.sql](file:///C:/Users/nisha/.gemini/antigravity/scratch/ecommerce_sales_analytics/schema.sql)**: Contains DDL statements to set up tables with proper relationships (foreign keys) and optimization indexes.
- **[seed_data.sql](file:///C:/Users/nisha/.gemini/antigravity/scratch/ecommerce_sales_analytics/seed_data.sql)**: Injects robust transaction history (spanning Q1 and Q2 2026) to simulate a live database environment.
- **[sales_analytics_queries.sql](file:///C:/Users/nisha/.gemini/antigravity/scratch/ecommerce_sales_analytics/sales_analytics_queries.sql)**: A collection of MySQL scripts focusing on **Sales Performance** metrics.

---

##  Database Schema

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    CATEGORIES ||--o{ PRODUCTS : categorizes
    PRODUCTS ||--o{ ORDER_ITEMS : contains
    ORDERS ||--|{ ORDER_ITEMS : includes

    CUSTOMERS {
        int customer_id PK
        string first_name
        string last_name
        string email
        string phone
        string city
        string state
        string country
        timestamp created_at
    }

    CATEGORIES {
        int category_id PK
        string category_name
        string description
    }

    PRODUCTS {
        int product_id PK
        string product_name
        int category_id FK
        decimal price
        int stock_quantity
        timestamp created_at
    }

    ORDERS {
        int order_id PK
        int customer_id FK
        datetime order_date
        string status
        string shipping_city
        string shipping_state
        timestamp created_at
    }

    ORDER_ITEMS {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price
    }
```

---

##  Analytics Metrics Covered

1. **Overall Performance Summary**: Calculates total orders, total units sold, gross revenue, and Average Order Value (AOV).
2. **Monthly Sales Performance & MoM Growth**: Evaluates sales trends over time and measures Month-over-Month (MoM) revenue growth using window functions (`LAG`).
3. **Category Contribution**: Breaks down orders, units sold, and revenue share percentages by product category.
4. **Top 5 Best-Selling Products**: Highlights products generating the most revenue.
5. **Customer Segmentation**: Differentiates revenue share and lifetime spending between one-time shoppers and repeat customers.
6. **Regional/State Performance**: Identifies top states by volume and revenue to target logistics and marketing campaigns.

---

##  How to Run the Project

You can run this project using the MySQL CLI or any database management tool (e.g., MySQL Workbench, DBeaver, TablePlus).

### Step 1: Initialize Database & Schema
Run the `schema.sql` script to create the `ecommerce_analytics` database and its tables:
```sql
source /path/to/ecommerce_sales_analytics/schema.sql;
```

### Step 2: Seed the Database
Populate the database with the pre-defined transaction dataset:
```sql
source /path/to/ecommerce_sales_analytics/seed_data.sql;
```

### Step 3: Run Analytics Queries
Run the queries in `sales_analytics_queries.sql` to calculate and view your sales insights:
```sql
source /path/to/ecommerce_sales_analytics/sales_analytics_queries.sql;
```
