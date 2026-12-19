# 🛒 Grocery Store Management — SQL Analytics Project

![SQL](https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL Analysis](https://img.shields.io/badge/Focus-Data%20Analysis%20%26%20Schema%20Design-0A66C2?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

---

## 📌 Project Description

The **Grocery Store Management** project simulates a real-world retail and grocery store relational database designed to manage inventory, suppliers, product categories, customers, employees, orders, and order line items. 

Built on a normalized **7-table relational schema**, this project demonstrates end-to-end SQL capabilities—from database design and referential integrity enforcement to complex multi-table analytical queries—to uncover actionable business insights across sales, revenue, customer behavior, supplier contribution, and employee performance.

### 🎯 Core Business Objectives
- **Database Design:** Implement a normalized relational database enforcing primary keys, `AUTO_INCREMENT`, and cascading foreign key constraints.
- **Data Extraction & Transformation:** Handle real-world data quirks, including extracting time-based trends from `VARCHAR`-formatted date fields.
- **Business Intelligence:** Track sales and revenue, monitor product availability, evaluate supplier/employee performance, and identify high-value customers.

---

## 🗂️ Database Schema & Relationships

The database consists of **7 interrelated tables**:

| Table Name | Description | Primary Key | Foreign Keys |
| :--- | :--- | :--- | :--- |
| **`supplier`** | Stores supplier details (`sup_name`, `address`). | `sup_id` (`TINYINT`) | — |
| **`categories`** | Contains product categories (e.g., Beverages, Snacks). | `cat_id` (`TINYINT`) | — |
| **`employees`** | Records employees who handle customer orders (`emp_name`, `hire_date`). | `emp_id` (`TINYINT`) | — |
| **`customers`** | Contains customer details (`cust_name`, `address`). | `cust_id` (`SMALLINT`) | — |
| **`products`** | Holds product info, pricing, supplier, and category links (`prod_name`, `price`). | `prod_id` (`TINYINT`) | `sup_id`, `cat_id` |
| **`orders`** | Logs customer orders processed by employees (`order_date`). | `ord_id` (`SMALLINT`) | `cust_id`, `emp_id` |
| **`order_details`** | Stores order line items, quantities, and pricing (`quantity`, `each_price`, `total_price`). | `ord_detID` (`SMALLINT`) | `ord_id`, `prod_id` |

### 🔗 Entity Relationships
- **One-to-Many (`1:N`):** `supplier` → `products`
- **One-to-Many (`1:N`):** `categories` → `products`
- **One-to-Many (`1:N`):** `products` → `order_details`
- **One-to-Many (`1:N`):** `orders` → `order_details`
- **One-to-Many (`1:N`):** `customers` → `orders`
- **One-to-Many (`1:N`):** `employees` → `orders`

---

## ⚙️ Requirements

### Software & Tooling
- **RDBMS:** MySQL 8.0+ (schema utilizes `TINYINT`, `SMALLINT`, `AUTO_INCREMENT`, `VARCHAR`, `TEXT`, and `DECIMAL(10,2)`).
- **SQL Client:** MySQL Workbench, DBeaver, or MySQL CLI for running scripts and viewing the ER diagram.
- **Presentation Tool:** Microsoft PowerPoint or Google Slides for presenting insights.

### Technical & Schema Requirements
- All primary keys configured with `AUTO_INCREMENT` where applicable.
- Referential integrity enforced via `FOREIGN KEY` constraints with `ON UPDATE CASCADE` and `ON DELETE CASCADE`.
- Exact column name alignment between CSV source files and SQL table definitions prior to data import.

### SQL Concepts Applied
- Multi-table `INNER` / `LEFT JOIN` operations
- Aggregations (`COUNT`, `SUM`, `AVG`) with `GROUP BY` and `HAVING`
- Subqueries, filtering (`WHERE`), sorting (`ORDER BY`), and pagination (`LIMIT`)
- Date/time parsing and extraction from `VARCHAR` columns (`order_date`, `hire_date`)

---

## 🚀 Execution Process

## Step 1: Clone the GitHub Repository

Open Command Prompt or VS Code Terminal and run the following commands.

```bash
git clone https://github.com/eshwar345/REPOSITORY_NAME.git
cd REPOSITORY_NAME
```

**Note:** Replace `REPOSITORY_NAME` with the actual name of your GitHub repository.

## Step 2: Verify MySQL Installation and Start the Server

Check whether MySQL is installed:

```bash
mysql --version
```

If MySQL is not recognized as a command, add the MySQL `bin` folder to your Windows PATH. The default location is usually:

```text
C:\Program Files\MySQL\MySQL Server 8.0\bin
```

Make sure the MySQL server is running. You can start the MySQL80 service through Windows Services or open MySQL Workbench.

## Step 3: Connect to MySQL

From the same terminal, connect to MySQL using:

```bash
mysql -u root -p
```

Enter your MySQL root password when prompted.

After successfully connecting, create the project database:

```sql
CREATE DATABASE IF NOT EXISTS grocery_store_management;
```

Select the database:

```sql
USE grocery_store_management;
```

## Step 4: Create Tables and Execute the SQL Script

Make sure your project `.sql` file is available in the repository folder.

Execute the SQL script from the MySQL command-line client:

```sql
SOURCE SQL_FILE_NAME.sql;
```

**Note:** Replace `SQL_FILE_NAME.sql` with the actual name of your SQL file. If the file is inside another folder, provide its relative path, for example:

```sql
SOURCE sql/SQL_FILE_NAME.sql;
```

The script will execute the SQL statements and create the required tables in the `grocery_store_management` database.

To exit the MySQL command-line client:

```sql
EXIT;
```