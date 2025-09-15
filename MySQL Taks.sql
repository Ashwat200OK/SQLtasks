
-- 1. Create the 'ecummerce' database
	Create database ecommerce;

-- 2. use the ecoummerce database
	USE ecommerce;

-- 3. create the cutomer table
	create Table customers (
		id int primary key auto_increment,
		name varchar(30),
		email varchar(50) unique,
		address varchar (255) 
	);

-- 4. drop the table
	drop table orders;

-- 5. Select the table
	select * from orders;

-- 6. create the order table
	CREATE TABLE orders (
		id INT PRIMARY KEY auto_increment,
		customer_id INT(10),
		product_details INT (5),
		order_date DATETIME,
		total_amount INT(8),
		constraint fk_customerID foreign key(customer_id) references customers(id),
		constraint fk_productID foreign key(product_details) references products(id)
	);

-- 7. create the products table
	CREATE TABLE products (
		id INT PRIMARY KEY auto_increment,
		prod_name varchar (100),
		price int(10),
		description varchar (255)
	);


-- 8. insert the values from the customers table

	INSERT INTO customers(name, email, address) VALUES
		('Arjun', 'arjun32@example.com', 'Mumbai'),
		('Priya', 'priya.k@example.com', 'Delhi'),
		('Ravi', 'ravi123@example.com', 'Bangalore'),
		('Sneha', 'sneha_r@example.com', 'Chennai'),
		('Karthik', 'karthikv@example.com', 'Hyderabad'),
		('Divya', 'divya88@example.com', 'Pune'),
		('Vikram', 'vikram_m@example.com', 'Ahmedabad'),
		('Anjali', 'anjali90@example.com', 'Kolkata'),
		('Rahul', 'rahul_d@example.com', 'Jaipur'),
		('Pooja', 'pooja@example.com', 'Surat'),
		('Nikhil', 'nikhil007@example.com', 'Noida'),
		('Meera', 'meera_s@example.com', 'Nagpur'),
		('Sandeep', 'sandeep123@example.com', 'Bhopal'),
		('Neha', 'neha_r@example.com', 'Lucknow'),
		('Amit', 'amit_k@example.com', 'Patna'),
		('Shreya', 'shreya21@example.com', 'Kanpur'),
		('Vikas', 'vikas_c@example.com', 'Ludhiana'),
		('Kavya', 'kavya_b@example.com', 'Amritsar'),
		('Manoj', 'manoj_x@example.com', 'Vadodara'),
		('Tanvi', 'tanvi_m@example.com', 'Agra'),
		('Harsha', 'harsha@example.com', 'Coimbatore'),
		('Ritika', 'ritika_d@example.com', 'Indore'),
		('Siddharth', 'sid_92@example.com', 'Thane'),
		('Ishita', 'ishita_g@example.com', 'Ranchi'),
		('Raj', 'raj77@example.com', 'Vijayawada');


-- 9. insert the multiple values of orders
	INSERT INTO orders(customer_id, product_details, order_date, total_amount) VALUES
		(1, 17, '2025-03-01', 290),
		(2, 4, '2025-03-02', 250),
		(3, 31, '2025-03-03', 199),
		(4, 12, '2025-03-04', 120),
		(5, 48, '2025-03-05', 280),
		(6, 29, '2025-03-06', 275),
		(7, 8, '2025-03-07', 240),
		(8, 36, '2025-03-08', 260),
		(9, 3, '2025-03-09', 190),
		(10, 45, '2025-03-10', 210),
		(11, 11, '2025-03-11', 270),
		(12, 21, '2025-03-12', 299),
		(13, 9, '2025-03-13', 225),
		(14, 43, '2025-03-14', 150),
		(15, 26, '2025-03-15', 230),
		(16, 5, '2025-03-16', 110),
		(17, 38, '2025-03-17', 295),
		(18, 10, '2025-03-18', 240),
		(19, 23, '2025-03-19', 280),
		(20, 16, '2025-03-20', 270),
		(21, 7, '2025-03-21', 180),
		(22, 33, '2025-03-22', 275),
		(23, 14, '2025-03-23', 290),
		(24, 27, '2025-03-24', 260),
		(25, 1, '2025-03-25', 100),
		(1, 44, '2025-03-26', 180),
		(2, 40, '2025-03-27', 295),
		(3, 18, '2025-03-28', 200),
		(4, 32, '2025-03-29', 175),
		(5, 2, '2025-03-30', 280),
		(6, 6, '2025-03-31', 145),
		(7, 41, '2025-04-01', 275),
		(8, 22, '2025-04-02', 190),
		(9, 37, '2025-04-03', 290),
		(10, 30, '2025-04-04', 295),
		(11, 20, '2025-04-05', 255),
		(12, 50, '2025-04-06', 270),
		(13, 19, '2025-04-07', 290),
		(14, 24, '2025-04-08', 280),
		(15, 34, '2025-04-09', 295),
		(16, 35, '2025-04-10', 299),
		(17, 28, '2025-04-11', 260),
		(18, 46, '2025-04-12', 240),
		(19, 15, '2025-04-13', 270),
		(20, 13, '2025-04-14', 200),
		(21, 39, '2025-04-15', 210),
		(22, 47, '2025-04-16', 270),
		(23, 25, '2025-04-17', 295),
		(24, 42, '2025-04-18', 250),
		(25, 49, '2025-04-19', 275),
		(3, 43, '2025-04-20', 290);

-- 10. insert the multiple values of products
	INSERT INTO products(prod_name, price, description) VALUES
		('Product A', 290, 'High-performance gadget for daily use'),
		('Product B', 250, 'Lightweight and durable with modern design'),
		('Product C', 199, 'Compact and efficient for travel needs'),
		('Product D', 120, 'Energy-saving and eco-friendly choice'),
		('Product E', 280, 'Stylish and user-friendly interface'),
		('Product F', 275, 'Ideal for home and office use'),
		('Product G', 240, 'Power-packed performance in a sleek build'),
		('Product H', 260, 'Trusted by professionals worldwide'),
		('Product I', 190, 'Budget-friendly option with premium features'),
		('Product J', 210, 'Crafted with care for everyday convenience'),
		('Product K', 270, 'Minimalist design with great usability'),
		('Product L', 299, 'Compact powerhouse with lasting battery'),
		('Product M', 225, 'Top-rated by satisfied customers'),
		('Product N', 150, 'Versatile and easy to carry'),
		('Product O', 230, 'Designed to make your life simpler'),
		('Product P', 110, 'Essential tool with smart functionality'),
		('Product Q', 295, 'Modern tech with a classic feel'),
		('Product R', 240, 'A must-have for tech enthusiasts'),
		('Product S', 280, 'Smart features in a compact size'),
		('Product T', 270, 'Reliable and easy to operate'),
		('Product U', 180, 'High customer satisfaction rating'),
		('Product V', 275, 'Crafted for precision and speed'),
		('Product W', 290, 'Excellent value for your money'),
		('Product X', 260, 'Built to last through tough conditions'),
		('Product Y', 100, 'Elegant, efficient, and affordable'),
		('Product Z', 180, 'Perfect for tech-savvy users'),
		('Product AA', 295, 'Top-tier materials and finish'),
		('Product AB', 200, 'Recommended for daily tasks'),
		('Product AC', 175, 'Feature-rich and easy to use'),
		('Product AD', 280, 'Revolutionary design, great value'),
		('Product AE', 145, 'Simple, smart, and effective'),
		('Product AF', 275, 'Compact design with full functionality'),
		('Product AG', 190, 'Handy companion for productivity'),
		('Product AH', 290, 'Best-in-class performance gear'),
		('Product AI', 295, 'Trusted brand with proven quality'),
		('Product AJ', 255, 'Great balance of style and function'),
		('Product AK', 270, 'Lightweight with solid build quality'),
		('Product AL', 290, 'Perfect blend of style and efficiency'),
		('Product AM', 280, 'Designed for long-lasting use'),
		('Product AN', 295, 'Streamlined interface and fast setup'),
		('Product AO', 299, 'Ultimate choice for performance lovers'),
		('Product AP', 260, 'Built with the latest technology'),
		('Product AQ', 240, 'Portable and extremely user-friendly'),
		('Product AR', 270, 'Combines style with power'),
		('Product AS', 200, 'Engineered for smooth operation'),
		('Product AT', 210, 'Everyday solution to everyday problems'),
		('Product AU', 270, 'Reliable choice for smart users'),
		('Product AV', 295, 'Sleek look with top-tier features'),
		('Product AW', 250, 'A favorite among tech lovers'),
		('Product AX', 275, 'Your go-to device for quick tasks'),
		('Product AY', 290, 'Efficient, elegant, and ergonomic');



-- Question Number: 1
-- Retrieve all customers who have placed an order in the last 30 days.
	Select customers.name, orders.order_date from customers join orders on customers.id=orders.customer_id where orders.order_date > '2025-03-18 00:00:00';

-- Question Number: 2
-- Get the total amount of all orders placed by each customer.
	Select customers.name, AVG(orders.total_amount) average_of_Orders from customers join orders on customers.id=orders.customer_id group by customers.name;
    
-- Question Number: 3
-- Update the price of Product C to 45.00.
    update products set price = 45 where id = 3;
    
-- Question Number: 4
-- Add a new column discount to the products table.
	Alter table products Add column discount int(10);
    
-- Question Number: 5
-- Retrieve the top 3 products with the highest price.
	select * from products order by price desc limit 3;
    
-- Question Number: 6
-- Get the names of customers who have ordered Product A.
	Select customers.name as CustomerName from customers join orders on customers.id=orders.customer_id where product_details = 1;

-- Question Number: 7
-- Join the orders and customers tables to retrieve the customer's name and order date for each order.	
	Select customers.name as CustomerName, orders.order_date as OrderDate from customers join orders on customers.id=orders.customer_id;
    
-- Question Number: 8
-- Retrieve the orders with a total amount greater than 150.00.
	Select * from orders where total_amount > 150;
    
-- Question Number: 9
-- Normalize the database by creating a separate table for order items and updating the orders table to reference the order_items table.

	-- 1. Drop the table
	drop table orders;
    
    -- 2. Create the new order table
	CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
	);
    
    -- 3. Create the order_items table
    CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
	);
    
    -- 4. Inset the values of orders
	INSERT INTO orders(customer_id, order_date, total_amount) VALUES
		(1, '2025-03-01', 290),
		(2, '2025-03-02', 250),
		(3, '2025-03-03', 199),
		(4, '2025-03-04', 120),
		(5, '2025-03-05', 280),
		(6, '2025-03-06', 275),
		(7, '2025-03-07', 240),
		(8, '2025-03-08', 260),
		(9, '2025-03-09', 190),
		(10, '2025-03-10', 210),
		(11, '2025-03-11', 270),
		(12, '2025-03-12', 299),
		(13, '2025-03-13', 225),
		(14, '2025-03-14', 150),
		(15, '2025-03-15', 230),
		(16, '2025-03-16', 110),
		(17, '2025-03-17', 295),
		(18, '2025-03-18', 240),
		(19, '2025-03-19', 280),
		(20, '2025-03-20', 270),
		(21, '2025-03-21', 180),
		(22, '2025-03-22', 275),
		(23, '2025-03-23', 290),
		(24, '2025-03-24', 260),
		(25, '2025-03-25', 100),
		(1, '2025-03-26', 180),
		(2, '2025-03-27', 295),
		(3, '2025-03-28', 200),
		(4, '2025-03-29', 175),
		(5, '2025-03-30', 280),
		(6, '2025-03-31', 145),
		(7, '2025-04-01', 275),
		(8, '2025-04-02', 190),
		(9, '2025-04-03', 290),
		(10, '2025-04-04', 295),
		(11, '2025-04-05', 255),
		(12, '2025-04-06', 270),
		(13, '2025-04-07', 290),
		(14, '2025-04-08', 280),
		(15, '2025-04-09', 295),
		(16, '2025-04-10', 299),
		(17, '2025-04-11', 260),
		(18, '2025-04-12', 240),
		(19, '2025-04-13', 270),
		(20, '2025-04-14', 200),
		(21, '2025-04-15', 210),
		(22, '2025-04-16', 270),
		(23, '2025-04-17', 295),
		(24, '2025-04-18', 250),
		(25, '2025-04-19', 275),
		(3, '2025-04-20', 290);
    
     -- 5. Inset the values of order_items
	INSERT INTO order_items (order_id, product_id) VALUES
		(1, 1),
		(2, 2),
		(3, 3),
		(4, 4),
		(5, 5),
		(6, 6),
		(7, 7),
		(8, 8),
		(9, 9),
		(10, 10),
		(11, 11),
		(12, 12),
		(13, 13),
		(14, 14),
		(15, 15),
		(16, 16),
		(17, 17),
		(18, 18),
		(19, 19),
		(20, 20),
		(21, 21),
		(22, 22),
		(23, 23),
		(24, 24),
		(25, 25),
		(26, 26),
		(27, 27),
		(28, 28),
		(29, 29),
		(30, 30),
		(31, 31),
		(32, 32),
		(33, 33),
		(34, 34),
		(35, 35),
		(36, 36),
		(37, 37),
		(38, 38),
		(39, 39),
		(40, 40),
		(41, 41),
		(42, 42),
		(43, 43),
		(44, 44),
		(45, 45),
		(46, 46),
		(47, 47),
		(48, 48),
		(49, 49),
		(50, 50),
		(51, 51);
    
-- Retrieve the average total of all orders.
-- Question Number: 10
	Select AVG(total_amount) as Average_Of_Total_Amount from orders
	


    

        




