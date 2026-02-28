CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE users(
user_id INT PRIMARY KEY AUTO_INCREMENT,
user_name VARCHAR(50) NOT NULL,
email VARCHAR(30) UNIQUE NOT NULL,
user_mobile VARCHAR(10) NOT NULL,
user_password VARCHAR(20) NOT NULL
);
CREATE TABLE admins(
admin_id INT PRIMARY KEY AUTO_INCREMENT,
admin_name VARCHAR(50),
admin_email VARCHAR(100),
admin_password VARCHAR(20)
);

CREATE TABLE products
(product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(100), 
product_desc VARCHAR(200),
product_price DECIMAL(10,2), 
product_category VARCHAR(50),
product_image VARCHAR(100)
);

CREATE TABLE all_order(
order_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT NOT NULL,
total_amount DECIMAL(10,2),
order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
delivery_address VARCHAR(100),
delivery_mobile VARCHAR(15),

FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE current_order(
order_item_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
product_id INT,
quantity INT,

FOREIGN KEY (order_id) REFERENCES all_order(order_id) ON DELETE CASCADE,
FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

select * from admins;
select * from users;
select * from products;
select * from all_order;
select * from current_order;
