CREATE DATABASE zomato;

USE zomato;

CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    item_id INT,
    quantity INT NOT NULL,
    delivery_address VARCHAR(255) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data into orders table
-- Insert sample data into orders table
INSERT INTO orders (user_id, item_id, quantity, delivery_address) VALUES
(1, 1, 2, '42 MG Road, Bengaluru'),
(2, 2, 1, '18 Residency Lane, Hyderabad'),
(3, 3, 3, '221B Baker Street, London'),
(4, 1, 1, '7 Park Avenue, Mumbai'),
(5, 2, 4, '56 Al Fahidi Street, Dubai');



CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL
);

-- Insert sample data into categories table
INSERT INTO categories (category_name) VALUES
('Vegetarian'),
('Non-Vegetarian'),
('Vegan');


CREATE TABLE IF NOT EXISTS items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category_id INT
);

-- Insert sample data into items table
INSERT INTO items (item_name, price, category_id) VALUES
('Biriyani', 150.00, 2),  -- Non-Vegetarian
('Paneer', 100.00, 1),    -- Vegetarian
('Butter Chicken', 200.00, 2);  -- Non-Vegetarian

CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10, 2),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- Insert sample data into order_items table
INSERT INTO order_items (order_id, item_id, quantity, price) VALUES
(1, 1, 2, 150.00),
(2, 2, 1, 100.00),
(3, 3, 3, 200.00);

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    amount DECIMAL(10, 2),
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data into payments table
INSERT INTO payments (order_id, payment_method, payment_status, amount) VALUES
(1, 'Credit Card', 'Paid', 300.00),
(2, 'Debit Card', 'Paid', 100.00),
(3, 'GPay', 'Pending', 600.00);


CREATE TABLE IF NOT EXISTS customers (
    user_id INT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    phone_number VARCHAR(15),
    email VARCHAR(255)
);

-- Insert sample data into customers table
-- Insert sample data into customers table
INSERT INTO customers (user_id, first_name, last_name, phone_number, email) VALUES
(1, 'Arjun', 'Mehta', '987-654-1200', 'arjun.mehta@gmail.com'),
(2, 'Sneha', 'Rao', '912-345-6789', 'sneha.rao@yahoo.com'),
(3, 'Karthik', 'Iyer', '998-877-6655', 'karthik.iyer@outlook.com'),
(4, 'Priya', 'Nair', '900-123-4567', 'priya.nair@hotmail.com'),
(5, 'Mohammed', 'Abulhasan', '984-562-8320', 'mohammed.abulhasan@gmail.com');
