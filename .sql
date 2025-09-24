-- creating database
CREATE DATABASE ecommerce_store;
USE ecommerce_store;

-- Categories
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Products
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Customers
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT
);

-- Orders
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2) NOT NULL,
    status ENUM('pending', 'shipped', 'delivered') DEFAULT 'pending',
    
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Order Items
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Shopping Cart
CREATE TABLE cart_items (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- Insert Categories
INSERT INTO categories (name) VALUES 
('Electronics'),
('Clothing');

-- Insert Products
INSERT INTO products (name, category_id, price, stock_quantity) VALUES 
('iPhone 14', 1, 999.99, 50),
('Samsung Galaxy S23', 1, 899.99, 30),
('Nike T-Shirt', 2, 29.99, 100),
('Adidas Sneakers', 2, 89.99, 25);

-- Insert Customers
INSERT INTO customers (first_name, last_name, email, phone, address) VALUES 
('John', 'kamau', 'john.kamau@email.com', '254-1234', '123 Main St, City'),
('Jane', 'akinyi', 'jane.akinyi@email.com', '254-5678', '456 Oak Ave, Town');

-- Insert Orders
INSERT INTO orders (customer_id, total_amount, status) VALUES 
(1, 1029.98, 'pending'),
(2, 119.98, 'shipped');

-- Insert Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES 
(1, 1, 1, 999.99),  -- John ordered 1 iPhone
(1, 3, 1, 29.99),   -- John also ordered 1 T-shirt
(2, 3, 2, 29.99),   -- Jane ordered 2 T-shirts
(2, 4, 1, 89.99);   -- Jane ordered 1 pair of sneakers

-- Insert Cart Items (current shopping carts)
INSERT INTO cart_items (customer_id, product_id, quantity) VALUES 
(1, 2, 1),  -- John has Samsung Galaxy in cart
(2, 1, 1);  -- Jane has iPhone in cart



-- View all products with categories
SELECT p.name AS product_name, c.name AS category, p.price, p.stock_quantity
FROM products p
JOIN categories c ON p.category_id = c.category_id;

-- View customer orders with details
SELECT 
    CONCAT(cu.first_name, ' ', cu.last_name) AS customer_name,
    o.order_id,
    o.order_date,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS item_total
FROM customers cu
JOIN orders o ON cu.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
ORDER BY cu.customer_id, o.order_id;

-- view  current shopping carts
SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    p.name AS product_name,
    ci.quantity,
    p.price,
    (ci.quantity * p.price) AS cart_total
FROM customers c
JOIN cart_items ci ON c.customer_id = ci.customer_id
JOIN products p ON ci.product_id = p.product_id;