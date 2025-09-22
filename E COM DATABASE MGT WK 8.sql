-- =============================================================================
-- Database Design and Normalization - E-commerce Store
-- This script creates a complete relational database for an e-commerce platform.
-- It includes tables with primary and foreign keys, as well as one-to-one,
-- one-to-many, and many-to-many relationships.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Database Creation
-- -----------------------------------------------------------------------------
-- First, drop the database if it already exists to ensure a clean slate.
DROP DATABASE IF EXISTS ECommerceDB;

-- Create the new database.
CREATE DATABASE ECommerceDB;

-- Select the new database to begin creating tables.
USE ECommerceDB;

-- -----------------------------------------------------------------------------
-- 2. Table Design and Relationships
-- -----------------------------------------------------------------------------

--
-- Table: Customers
-- This table stores customer information.
-- Relationship: One-to-Many with 'Orders'.
-- Constraints:
--   - customer_id is the primary key.
--   - customer_name and email are required (NOT NULL).
--   - email must be unique to prevent duplicate accounts.
--
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20)
);

--
-- Table: Addresses
-- This table stores customer shipping addresses.
-- Relationship: One-to-One with 'Customers'.
-- Constraints:
--   - address_id is the primary key.
--   - customer_id is a foreign key, also a unique key to enforce the 1-to-1 relationship.
--   - street, city, state, and zip_code are required.
--
CREATE TABLE Addresses (
    address_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT UNIQUE NOT NULL,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    zip_code VARCHAR(10) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

--
-- Table: Categories
-- This table stores product categories to avoid repeating category names in the products table.
-- Relationship: One-to-Many with 'Products'.
-- Constraints:
--   - category_id is the primary key.
--   - category_name must be unique and is required.
--
CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) UNIQUE NOT NULL
);

--
-- Table: Products
-- This table stores information about each product.
-- Relationship: One-to-Many with 'Categories'.
--               Many-to-Many with 'Orders' (via the Order_Items table).
-- Constraints:
--   - product_id is the primary key.
--   - product_name and price are required.
--   - category_id is a foreign key referencing the 'Categories' table.
--
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

--
-- Table: Orders
-- This table tracks customer orders.
-- Relationship: One-to-Many with 'Customers'.
--               Many-to-Many with 'Products' (via the Order_Items table).
-- Constraints:
--   - order_id is the primary key.
--   - customer_id is a foreign key referencing the 'Customers' table.
--   - order_date is required and defaults to the current timestamp.
--
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

--
-- Table: Order_Items
-- This is a junction table that resolves the many-to-many relationship
-- between 'Orders' and 'Products'.
-- Constraints:
--   - Composite primary key on (order_id, product_id) to ensure uniqueness
--     for each product within a single order.
--   - Foreign keys link to 'Orders' and 'Products'.
--   - quantity is required.
--
CREATE TABLE Order_Items (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
