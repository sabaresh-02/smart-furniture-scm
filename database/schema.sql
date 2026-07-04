CREATE DATABASE furniture_db;
USE furniture_db;

-- Users Table
CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100),
  email VARCHAR(100) UNIQUE,
  password VARCHAR(255),
  role ENUM('Admin','ShopOwner','Supplier','Customer'),
  phone VARCHAR(15),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Suppliers Table
CREATE TABLE suppliers (
  supplier_id INT AUTO_INCREMENT PRIMARY KEY,
  supplier_name VARCHAR(100),
  contact_person VARCHAR(100),
  phone VARCHAR(15),
  email VARCHAR(100),
  address TEXT,
  trust_score DECIMAL(5,2) DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products Table
CREATE TABLE products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(100),
  category VARCHAR(100),
  price DECIMAL(10,2),
  stock INT,
  reorder_level INT,
  supplier_id INT,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- Orders Table
CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(100),
  product_id INT,
  quantity INT,
  total_amount DECIMAL(10,2),
  order_status VARCHAR(30),
  order_date DATE,
  expected_delivery DATE,
  FOREIGN KEY(product_id) REFERENCES products(product_id)
);

-- Delivery Table
CREATE TABLE deliveries (
  delivery_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT,
  supplier_id INT,
  dispatch_date DATE,
  delivery_date DATE,
  delivery_status VARCHAR(30),
  delay_days INT DEFAULT 0,
  FOREIGN KEY(order_id) REFERENCES orders(order_id),
  FOREIGN KEY(supplier_id) REFERENCES suppliers(supplier_id)
);

-- Inventory Table
CREATE TABLE inventory (
  inventory_id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT,
  available_stock INT,
  reorder_level INT,
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(product_id) REFERENCES products(product_id)
);

-- Notifications Table
CREATE TABLE notifications (
  notification_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  message TEXT,
  notification_type VARCHAR(50),
  status VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(user_id) REFERENCES users(user_id)
);

-- AI Prediction Table
CREATE TABLE ai_predictions (
  prediction_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT,
  delay_probability DECIMAL(5,2),
  expected_delay_days INT,
  risk_level VARCHAR(20),
  predicted_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(order_id) REFERENCES orders(order_id)
);

-- Supplier Trust Score Table
CREATE TABLE supplier_scores (
  score_id INT AUTO_INCREMENT PRIMARY KEY,
  supplier_id INT,
  delivery_speed INT,
  completion_rate INT,
  delay_frequency INT,
  customer_feedback INT,
  trust_score DECIMAL(5,2),
  FOREIGN KEY(supplier_id) REFERENCES suppliers(supplier_id)
);

-- Reports Table
CREATE TABLE reports (
  report_id INT AUTO_INCREMENT PRIMARY KEY,
  report_name VARCHAR(100),
  report_type VARCHAR(50),
  generated_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert Sample Data
INSERT INTO users (full_name, email, password, role, phone)
VALUES ('Admin', 'admin@gmail.com', '123456', 'Admin', '9876543210');

INSERT INTO suppliers (supplier_name, contact_person, phone, email, address, trust_score)
VALUES ('ABC Furniture', 'Raj', '9876543210', 'abc@gmail.com', 'Chennai', 95.50);

INSERT INTO suppliers (supplier_name, contact_person, phone, email, address, trust_score)
VALUES ('XYZ Wood', 'Kumar', '9876543211', 'xyz@gmail.com', 'Bangalore', 82.00);

INSERT INTO products (product_name, category, price, stock, reorder_level, supplier_id)
VALUES ('Wooden Sofa', 'Sofa', 25000, 50, 10, 1);