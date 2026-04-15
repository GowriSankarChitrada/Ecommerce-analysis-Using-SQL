-- Customers
INSERT INTO Customers VALUES
(1, 'Rahul', 'Hyderabad', '2024-01-10'),
(2, 'Sneha', 'Bangalore', '2024-02-15'),
(3, 'Amit', 'Mumbai', '2024-03-20'),
(4, 'Priya', 'Delhi', '2024-04-25');

-- Products
INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 60000),
(2, 'Phone', 'Electronics', 30000),
(3, 'Shoes', 'Fashion', 2000),
(4, 'Watch', 'Accessories', 5000);

-- Orders
INSERT INTO Orders VALUES
(1, 1, '2024-05-01'),
(2, 2, '2024-05-03'),
(3, 1, '2024-06-10'),
(4, 3, '2024-06-15');

-- Order Items
INSERT INTO Order_Items VALUES
(1, 1, 1, 1),
(2, 1, 3, 2),
(3, 2, 2, 1),
(4, 3, 4, 3),
(5, 4, 1, 1);