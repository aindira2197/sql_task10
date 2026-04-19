CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(255),
  email VARCHAR(255),
  phone VARCHAR(20),
  address VARCHAR(255)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  total DECIMAL(10, 2),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  name VARCHAR(255),
  price DECIMAL(10, 2)
);

CREATE TABLE order_items (
  order_id INT,
  product_id INT,
  quantity INT,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (customer_id, name, email, phone, address)
VALUES
(1, 'John Doe', 'john@example.com', '123-456-7890', '123 Main St'),
(2, 'Jane Doe', 'jane@example.com', '987-654-3210', '456 Elm St'),
(3, 'Bob Smith', 'bob@example.com', '555-123-4567', '789 Oak St');

INSERT INTO orders (order_id, customer_id, order_date, total)
VALUES
(1, 1, '2022-01-01', 100.00),
(2, 1, '2022-01-15', 200.00),
(3, 2, '2022-02-01', 50.00),
(4, 3, '2022-03-01', 150.00);

INSERT INTO products (product_id, name, price)
VALUES
(1, 'Product A', 10.00),
(2, 'Product B', 20.00),
(3, 'Product C', 30.00);

INSERT INTO order_items (order_id, product_id, quantity)
VALUES
(1, 1, 2),
(1, 2, 1),
(2, 1, 3),
(2, 3, 2),
(3, 2, 1),
(4, 1, 1),
(4, 3, 1);

CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);

SELECT c.name, o.order_id, o.order_date, oi.product_id, p.name AS product_name, oi.quantity
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.customer_id = 1 AND o.order_date BETWEEN '2022-01-01' AND '2022-01-31';

SELECT c.name, o.order_id, o.order_date, oi.product_id, p.name AS product_name, oi.quantity
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.customer_id = 1 AND o.order_date BETWEEN '2022-01-01' AND '2022-01-31'
ORDER BY o.order_date DESC;

SELECT c.name, o.order_id, o.order_date, oi.product_id, p.name AS product_name, oi.quantity
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.customer_id = 1 AND o.order_date BETWEEN '2022-01-01' AND '2022-01-31'
ORDER BY o.order_date DESC
LIMIT 10;

SELECT c.name, o.order_id, o.order_date, oi.product_id, p.name AS product_name, oi.quantity
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.customer_id = 1 AND o.order_date BETWEEN '2022-01-01' AND '2022-01-31'
ORDER BY o.order_date DESC
LIMIT 10 OFFSET 5;