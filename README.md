# 🚚 Delivery Management System

## 📌 About the Project

This project consists of designing and managing a relational database for a delivery management system.

The objective is to organize delivery information, manage couriers, track delivery statuses, and monitor delivery amounts using SQL and MySQL.

The database helps keep information structured, maintain relationships between data, and perform queries to analyze delivery operations.

## 🎯 Project Objectives

- Create and manage a relational database.
- Store courier information.
- Manage delivery records.
- Establish relationships between tables using primary keys and foreign keys.
- Track delivery statuses.
- Calculate delivery amounts and totals.
- Retrieve and analyze information using SQL queries.

## 🗄️ Database Structure

The database contains two main tables:

### 1. Couriers

Stores information about delivery couriers.

| Column | Description |
|---|---|
| id | Unique courier identifier |
| name | Courier name (unique) |
| phone | Courier phone number |
| vehicle_type | Car or motorcycle |
| description | Additional information |

### 2. Deliveries

Stores information about deliveries.

| Column | Description |
|---|---|
| id | Unique delivery identifier |
| order_reference | Order reference |
| description | Delivery description |
| amount | Delivery amount |
| status | Pending or delivered |
| delivery_date | Delivery date |
| courier_id | Associated courier ID |

### 🔗 Database Relationship

The database uses a **One-to-Many (1:N)** relationship:

- One courier can handle multiple deliveries.
- Each delivery belongs to one courier.
- `courier_id` is a foreign key referencing `couriers.id`.

## 🛠️ Technologies Used

- **MySQL:** Relational database management system.
- **SQL:** Creating tables, inserting, updating, deleting, and retrieving data.
- **Docker:** Running and managing the database environment using containers.
- **DBML:** Describing and visualizing the database structure.

## 📚 SQL Concepts Practiced

- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- SELECT
- UPDATE
- DELETE
- ALTER TABLE
- PRIMARY KEY and FOREIGN KEY
- UNIQUE and NOT NULL constraints
- ENUM and DEFAULT values
- CHECK constraints
- WHERE and ORDER BY
- GROUP BY
- COUNT(), SUM()
- Aggregate queries and data analysis

## 🐳 Docker Documentation

I created a separate documentation explaining Docker from the beginning, including its purpose, concepts, and installation instructions.

📖 **Read my Docker documentation here:**

[Simple Docker Documentation](https://app.notion.com/p/SIMPLE-DOCKER-DOCUMENTATION-43822d3f1cce80159351f6b6a5893760)




## 🚀 Learning Goals

This project is part of my journey in learning SQL, relational database design, and Docker.

It allows me to practice database creation, relationships, data manipulation, and querying while understanding how databases can be managed inside Docker containers.

---

**Made with 💻 and ☕ while learning SQL & Docker.**
