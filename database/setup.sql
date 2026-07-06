-- Create Jamanas Database (Renamed from Jamans)
CREATE DATABASE IF NOT EXISTS Jamanas;
USE Jamanas;

-- Create Users Table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    phoneNumber VARCHAR(20) NOT NULL,
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    zipCode VARCHAR(20),
    country VARCHAR(100),
    isActive BOOLEAN DEFAULT true,
    role VARCHAR(50) DEFAULT 'CUSTOMER',
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP
);

-- Create Products Table
CREATE TABLE IF NOT EXISTS products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL,
    category VARCHAR(100) NOT NULL,
    imageUrl VARCHAR(500),
    sku VARCHAR(100),
    details TEXT,
    isActive BOOLEAN DEFAULT true,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Orders Table
CREATE TABLE IF NOT EXISTS orders (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    userId BIGINT NOT NULL,
    totalAmount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    shippingAddress TEXT,
    shippingCity VARCHAR(100),
    shippingState VARCHAR(100),
    shippingZip VARCHAR(20),
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    paymentMethod VARCHAR(50),
    isShipped BOOLEAN DEFAULT false,
    shippedDate TIMESTAMP NULL,
    FOREIGN KEY (userId) REFERENCES users(id)
);

-- Create Order Items Table
CREATE TABLE IF NOT EXISTS order_items (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    orderId BIGINT NOT NULL,
    productId BIGINT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (orderId) REFERENCES orders(id),
    FOREIGN KEY (productId) REFERENCES products(id)
);

-- Create Payments Table
CREATE TABLE IF NOT EXISTS payments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    orderId BIGINT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    paymentMethod VARCHAR(50) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    transactionId VARCHAR(255),
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    remarks TEXT,
    FOREIGN KEY (orderId) REFERENCES orders(id)
);

-- Create Cart Table (Optional, for persistent carts)
CREATE TABLE IF NOT EXISTS cart (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    userId BIGINT NOT NULL,
    productId BIGINT NOT NULL,
    quantity INT NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES users(id),
    FOREIGN KEY (productId) REFERENCES products(id)
);

-- Create Indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_orders_userId ON orders(userId);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_payments_orderId ON payments(orderId);
CREATE INDEX idx_order_items_orderId ON order_items(orderId);

-- Insert sample products
INSERT INTO products (name, description, price, quantity, category, sku, isActive) VALUES
('Laddus Assorted', 'A mix of traditional laddus made with pure ghee', 15.99, 100, 'Sweets', 'LAD-001', true),
('Katlis - Gram Flour', 'Crispy katlis made with gram flour and ghee', 12.99, 150, 'Sweets', 'KAT-001', true),
('Murukulu', 'Crispy spiral snack made with rice flour', 8.99, 200, 'Snacks', 'MUR-001', true),
('Mixture Special', 'Savory snack mix with peanuts and spices', 10.99, 180, 'Snacks', 'MIX-001', true),
('Chekkalu', 'Traditional rice and lentil savory', 9.99, 120, 'Snacks', 'CHE-001', true),
('Kajas', 'Sweet pastry rolls with jaggery filling', 14.99, 90, 'Sweets', 'KAJ-001', true);

-- Verify database creation
SHOW TABLES;
SELECT * FROM products LIMIT 5;
