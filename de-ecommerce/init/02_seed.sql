INSERT INTO customers (full_name, email) VALUES
  ('Nguyen Van A','a@example.com'),('Tran Thi B','b@example.com');
INSERT INTO products (name, price) VALUES
  ('Keyboard',25.00),('Mouse',12.50),('Monitor',180.00);
INSERT INTO orders (customer_id, status) VALUES (1,'paid'),(2,'new');
INSERT INTO order_items VALUES (1,1,1),(1,2,2),(2,3,1);
