
CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    category_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Pending','Shipped','Delivered') DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE OrderItems (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


INSERT INTO Users (name, email, password) VALUES
('Osama', 'osama@example.com', 'pass123'),
('Ahmad', 'ahmad@example.com', 'pass123'),
('Sara', 'sara@example.com', 'pass123'),
('Hiba', 'hiba@example.com', 'pass123'),
('Mohammad', 'mohammad@example.com', 'pass123');

INSERT INTO Categories (name, description) VALUES
('Electronics', 'Devices and gadgets'),
('Clothing', 'Men and women clothing'),
('Books', 'Educational and entertainment books');

INSERT INTO Products (name, description, price, stock, category_id) VALUES
('Laptop', 'Gaming laptop', 1200.00, 10, 1),
('Smartphone', 'Android phone', 600.00, 20, 1),
('Headphones', 'Wireless headphones', 150.00, 30, 1),
('T-Shirt', 'Cotton t-shirt', 20.00, 50, 2),
('Jeans', 'Blue denim jeans', 40.00, 25, 2),
('Jacket', 'Winter jacket', 80.00, 15, 2),
('Novel', 'Fiction novel', 15.00, 40, 3),
('Textbook', 'Computer Science book', 60.00, 10, 3),
('Cookbook', 'Recipes collection', 25.00, 12, 3),
('Tablet', '10 inch tablet', 300.00, 8, 1);

INSERT INTO Orders (user_id, status) VALUES
(1, 'Pending'),
(2, 'Pending'),
(3, 'Pending');

INSERT INTO OrderItems (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 1200.00),
(1, 4, 2, 20.00),
(2, 2, 1, 600.00),
(2, 5, 1, 40.00),
(3, 7, 3, 15.00),
(3, 8, 1, 60.00);

SELECT name, price, stock FROM Products;

SELECT * FROM Orders WHERE user_id = 1;

SELECT name, price FROM Products WHERE category_id = 1;


SELECT o.order_id, u.name, SUM(oi.quantity * oi.price) AS total_amount
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
JOIN OrderItems oi ON o.order_id = oi.order_id
GROUP BY o.order_id, u.name;

SELECT p.name, SUM(oi.quantity) AS total_sold
FROM OrderItems oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.name
ORDER BY total_sold DESC
LIMIT 1;

SELECT u.name, COUNT(o.order_id) AS total_orders
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.name;

SELECT o.order_id, p.name AS product_name, oi.quantity,
       (oi.quantity * oi.price) AS total_price
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;



UPDATE Products
SET stock = stock - 1
WHERE product_id = 1;

UPDATE Orders
SET status = 'Shipped'
WHERE order_id = 1;

DELETE FROM Products
WHERE product_id = 10;
