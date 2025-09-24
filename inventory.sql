-- Inventory Tracking System Database
CREATE DATABASE IF NOT EXISTS inventory_tracking;
USE inventory_tracking;

-- Table for product categories
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- Table for suppliers
CREATE TABLE suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    address TEXT
);

-- Table for products
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- Table for inventory levels
CREATE TABLE inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL UNIQUE,
    quantity INT NOT NULL DEFAULT 0,
    min_stock_level INT NOT NULL DEFAULT 5,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Table for inventory transactions (stock movements)
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    transaction_type ENUM('IN', 'OUT') NOT NULL,
    quantity INT NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert sample data

-- Categories
INSERT INTO categories (category_name, description) VALUES
('Flowers', 'Fresh flowers for decoration and gifting'),
('House Plants', 'Indoor potted plants for homes and offices'),
('Seedlings', 'Young plants ready for transplanting'),
('Herbs', 'Culinary and medicinal herb plants'),
('Succulents', 'Low-maintenance succulents and cacti'),
('Fruit Trees', 'Small fruit tree saplings for gardens');

-- Suppliers
INSERT INTO suppliers (supplier_name, contact_person, phone, email) VALUES
('Dave Juna Supplies', 'Dave Juna', '555-1001', 'dave.juna@greensupplies.com'),
('Rabb Unnei Farms', 'Rabb Unnei', '555-1002', 'rabb.unnei@farmsupply.com'),
('Earl Ginng Greenhouse', 'Earl Ginng', '555-1003', 'earl.ginng@greenhouse.com'),
('Kamapa Agro', 'Kamapa', '555-1004', 'kamapa@agrosupply.com'),
('Ilese Gardens', 'Ilese', '555-1005', 'ilese@gardens.com'),
('Oopa Wendys Botanicals', 'Oopa Wendys', '555-1006', 'oopa.w@botanicals.com');

-- Products
INSERT INTO products (product_name, description, sku, price, category_id, supplier_id) VALUES
('Rose Bouquet', 'Freshly cut red rose bouquet (12 stems)', 'FL-1001', 15.99, 1, 1),
('Tulip Mix', 'Assorted colorful tulip stems (10 pack)', 'FL-1002', 12.50, 1, 2),
('Peace Lily', 'Low-light indoor potted Peace Lily', 'HP-2001', 25.00, 2, 3),
('Snake Plant', 'Air-purifying snake plant in ceramic pot', 'HP-2002', 30.00, 2, 4),
('Tomato Seedlings', 'Healthy tomato seedlings (tray of 12)', 'SD-3001', 8.99, 3, 5),
('Lettuce Seedlings', 'Crisp lettuce seedlings (tray of 12)', 'SD-3002', 7.50, 3, 5),
('Basil Plant', 'Fresh basil herb in small pot', 'HB-4001', 5.99, 4, 6),
('Mint Plant', 'Potted mint herb ready to harvest', 'HB-4002', 4.99, 4, 6),
('Mini Succulent Pack', 'Pack of 3 assorted mini succulents', 'SC-5001', 14.99, 5, 2),
('Mango Sapling', 'Young grafted mango tree sapling', 'FT-6001', 20.00, 6, 3);

-- Inventory
INSERT INTO inventory (product_id, quantity, min_stock_level) VALUES
(1, 50, 10),
(2, 40, 10),
(3, 20, 5),
(4, 15, 5),
(5, 80, 20),
(6, 60, 20),
(7, 30, 10),
(8, 25, 10),
(9, 40, 10),
(10, 10, 3);

-- Transactions
INSERT INTO transactions (product_id, transaction_type, quantity, notes) VALUES
(1, 'IN', 60, 'Initial stock - roses'),
(2, 'IN', 50, 'Initial stock - tulips'),
(3, 'IN', 25, 'Initial stock - peace lilies'),
(4, 'IN', 20, 'Initial stock - snake plants'),
(5, 'IN', 100, 'Initial stock - tomato seedlings'),
(6, 'IN', 80, 'Initial stock - lettuce seedlings'),
(7, 'IN', 35, 'Initial stock - basil'),
(8, 'IN', 30, 'Initial stock - mint'),
(9, 'IN', 50, 'Initial stock - succulents'),
(10, 'IN', 15, 'Initial stock - mango saplings'),
(1, 'OUT', 10, 'Bulk order for wedding event'),
(5, 'OUT', 15, 'Sold to local farmer market');
