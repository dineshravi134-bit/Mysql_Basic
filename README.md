# MySQL_Basic – DDL Commands & Constraints

This repository contains the **Data Analytics (DA) Module-3** MySQL assignment focused on designing, modifying, and managing an **Employee Database** using **Data Definition Language (DDL)** commands and **Integrity Constraints**.

---

## 📋 Project Overview

The objective of this project is to build and manage a relational Employee Database consisting of three linked tables (`Departments`, `Location`, and `Employees`) while ensuring data integrity, referential consistency, and proper schema management in **MySQL Workbench**.

---

## 🗂️ Repository Contents

| File Name | Description |
| :--- | :--- |
| `A1.sql` | Complete MySQL script containing all DDL operations and table recreation with constraints. |
| `DDL Commands.pdf` | Execution screenshots from MySQL Workbench confirming successful query runs. |
| `MySQL Assignment 1 – DDL Commands & Constraints_2.pdf` | Assignment prompt, ER diagram, requirements, and evaluation rubric. |
| `README.md` | Project documentation and overview. |

---

## 🗄️ Database Schema

The database manages organizational data across three normalized tables with One-to-Many (`1:*`) relationships:

1. **`Departments`**
   * `Department_Id` (`INT`, `PRIMARY KEY`)
   * `Department_Name` (`VARCHAR`, `NOT NULL`, `UNIQUE`)

2. **`Location`**
   * `Location_id` (`INT`, `AUTO_INCREMENT`, `PRIMARY KEY`)
   * `Location_name` (`VARCHAR`, `NOT NULL`, `UNIQUE`)

3. **`Employees`**
   * `Employees_id` (`INT`, `PRIMARY KEY`)
   * `Employees_name` (`VARCHAR`, `NOT NULL`)
   * `Gender` (`ENUM('m', 'f')`, `NOT NULL`)
   * `Age` (`INT`, `CHECK (age >= 18)`)
   * `Hire_date` (`DATE`, `DEFAULT (CURRENT_DATE())`)
   * `Department_Id` (`INT`, `FOREIGN KEY` referencing `Departments(Department_Id)`)
   * `Location_id` (`INT`, `FOREIGN KEY` referencing `Location(Location_id)`)

---

## ⚙️ Tasks Completed

### Part 1: DDL Commands
* **`CREATE`**: Created database `A1` and initialized `Departments`, `Location`, and `Employees` with primary and foreign keys.
* **`ALTER`**:
  * Added the `Email` column (`VARCHAR(100)`) to `Employees`.
  * Modified `Designation` to `VARCHAR(300)` to support longer titles.
  * Dropped the `Age` column from `Employees`.
  * Renamed `Hire_Date` to `Date_of_Joining`.
* **`RENAME`**: Renamed `Departments` to `Department_Info` and `Location` to `Locations`.
* **`TRUNCATE`**: Cleared all records from `Employees` using `TRUNCATE TABLE`.
* **`DROP`**: Dropped the `Employees` table and executed `DROP DATABASE IF EXISTS`.

### Part 2: Database Recreation with Constraints
* Recreated the `Employee` database and selected it with `USE Employee;`.
* Applied `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`, `AUTO_INCREMENT`, `ENUM`, `CHECK (age >= 18)`, and `DEFAULT (CURRENT_DATE())` constraints across the three tables.

---

## 🛠️ Tools Used

* **MySQL Server 8.0**
* **MySQL Workbench**

---

## 🚀 How to Run

1. Open **MySQL Workbench** and connect to your local MySQL 8.0 instance.
2. Open `A1.sql` (`File` → `Open SQL Script...`).
3. Run the queries section by section (or execute the entire script) to observe the DDL lifecycle and final constrained schema.
4. Refer to `DDL Commands.pdf` to verify the expected execution outputs.
