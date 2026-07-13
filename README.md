# TU E-Bookstore Database

A relational database project designed for an online bookstore system, built as part of a coursework assignment at Tribhuvan University (TU). The project models core e-commerce functionality including book inventory, customer accounts, orders, reviews, shopping carts, and payments.

## 📋 Overview

This SQL script creates a complete database schema (`TUs_EBookstore`) along with sample data to simulate a working bookstore platform.

## 🗂️ Database Schema

The database consists of the following tables:

| Table | Description |
|---|---|
| **Books** | Stores book details — title, author, genre, ISBN, publisher, and warehouse quantity |
| **Orders** | Tracks customer orders linked to books, including quantity and status |
| **Customers** | Stores customer account information |
| **Reviews** | Customer reviews and ratings for books |
| **ShoppingCart** | Items added to a customer's cart before checkout |
| **Receipts** | Payment receipts linked to orders |
| **Warehouse** | Stock levels for each book |
| **Feedbacks** | Additional customer feedback on books |
| **PaymentsReceived** | Records of payments received from customers |

### Entity Relationships
- `Orders`, `Reviews`, `ShoppingCart`, `Warehouse`, and `Feedbacks` all reference `Books` via `BookID`
- `Reviews`, `ShoppingCart`, `Receipts`, `Feedbacks`, and `PaymentsReceived` reference `Customers` via `CustomerID`
- `Receipts` references `Orders` via `OrderID`

## 🚀 Getting Started

### Prerequisites
- MySQL Server (or a compatible RDBMS) installed locally
- A SQL client such as MySQL Workbench, DBeaver, or the command line

### Running the Script
1. Clone this repository:
   ```
   git clone https://github.com/YOUR-USERNAME/TU-EBookstore-SQL.git
   ```
2. Open the `.sql` file in your SQL client.
3. Run the script to create the database, tables, and populate them with sample data.

## ⚠️ Note on Sample Data

This project uses **fabricated sample data** for demonstration purposes only — customer names, emails, and passwords are not real. 

The `Customers` table stores passwords in plain text for simplicity, since password hashing was outside the scope of this assignment. In a production system, passwords should always be hashed and salted (e.g. using bcrypt) rather than stored as plain text.

## 🛠️ Tech Stack
- SQL (MySQL-compatible syntax)

## 📄 License
This project was created for academic purposes as part of a university assignment.
