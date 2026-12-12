create database ecommerceanalytic;
use ecommerceanalytic;

-- 1. customer table
create table customers
(
customerid int primary key auto_increment,
firstName varchar(50),
lastName varchar(50),
Gender varchar(10),
DOB date,
Email varchar(100) unique,
Phone varchar(15),
RegistrationDate date
); 

-- 2. Addresses table
create table Addresses
(
AddressID int primary key auto_increment,
customerid int,
HouseNo varchar(20),
Street varchar(100),
City varchar(50),
State varchar(50),
Country varchar(50),
Pincode varchar(10),

foreign key(customerid)
references customers(customerid)
); 

-- 3. Categories Table
create table Categories
(
CategoryID int primary key auto_increment,
CategoryName varchar(50),
ParentCategory varchar(50)
); 

-- 4. Suppliers table
create table Suppliers
(
SupplierID int primary key auto_increment,
SupplierName varchar(100),
City varchar(50),
State varchar(50),
Country varchar(50),
Phone varchar(15),
Email varchar(100)
); 

-- 5. Product table
create table Products
(
ProductID int primary key auto_increment,
ProductName varchar(100),
CategoryID int,
SupplierID int,
Brand varchar(50),
CostPrice decimal(10,2),
SellingPrice decimal(10,2),
LaunchDate date,
Rating decimal(2,1),

foreign key(CategoryID) references Categories(CategoryID),
foreign key(SupplierID) references Suppliers(SupplierID)
);

-- 6. Inventory table
create table Inventory
(
InvertoryID int primary key auto_increment,
ProductID int,
Warehouse varchar(50),
StockAvailable int,
ReorderLevel int,
LastUpdated date,

foreign key(ProductID) references Products(ProductID)
); 

-- 7. Order table
create table Orders
(
OrderID int primary key auto_increment,
customerid int,
OrderDate date,
OrderStatus varchar(50),
OrderTotal decimal(10,2),
CouponCode varchar(20),

foreign key(customerid) references customers(customerid)
);  

-- 8. Order items Table
create table OrderItems
(
OrderItemID int primary key auto_increment,
OrderID int,
ProductID int,
Quantity int,
UnitPrice decimal(10,2),
Discount decimal(10,2),
GST decimal(10,2),
TotalPrice decimal(10,2),

foreign key(OrderID) references Orders(OrderID),
foreign key(ProductID) references Products(ProductID)
);

--  9. Payment table
create table Payments
(
PaymentID int primary key auto_increment,
OrderID int,
PaymentMode varchar(30),
PaymentDate date,
PaymentStatus varchar(30),
TransactionRef varchar(50),

foreign key(OrderID) references Orders(OrderID)
);

-- 10. Shipments table
create table Shipments(
ShipmentID int primary key auto_increment,
OrderID int,
Courier varchar(50),
TrackingNumber varchar(50),
ShipmentDate date,
DeliveryDate date,
DeliveryStatus varchar(50),

foreign key(OrderID) references Orders(OrderID)
);

-- 11. Product reviews table
create table ProductReviews
(
ReviewID int primary key auto_increment,
customerid int,
ProductID int,
Rating int,
ReviewText varchar(500),
ReviewDate date,
foreign key(customerid) references customers(customerid),
foreign key(ProductID) references Products(ProductID)
);  

-- 12. Discount table
create table Discounts
(
DiscountID int primary key auto_increment,
ProductID int,
DiscountPercent decimal(5,2),
StartDate date,
EndDate date,

foreign key(ProductID) references Products(ProductID)
); 


-- Insert master data sql
-- 1. insert catogories
INSERT INTO Categories
(CategoryName, ParentCategory)
VALUES
('Mobiles','Electronics'),
('Laptops','Electronics'),
('Accessories','Electronics'),
('Mens Fashion','Fashion'),
('Womens Fashion','Fashion'),
('Books','Education'),
('Home Appliances','Home'),
('Furniture','Home'),
('Groceries','Daily Needs'),
('Sports','Fitness');

-- 2. insert suppliers
INSERT INTO Suppliers
(SupplierName, City, State, Country, Phone, Email)
VALUES('TechWorld India','Bangalore','Karnataka','India','9876500011','techworld@gmail.com'),
('Digital Hub','Hyderabad','Telangana','India','9876500012','digitalhub@gmail.com'),
('Smart Electronics','Delhi','Delhi','India','9876500013','smartelectronics@gmail.com'),
('Fashion Planet','Mumbai','Maharashtra','India','9876500014','fashionplanet@gmail.com'),
('Style Mart','Ahmedabad','Gujarat','India','9876500015','stylemart@gmail.com'),
('Book House','Pune','Maharashtra','India','9876500016','bookhouse@gmail.com'),
('Home Comforts','Chennai','Tamil Nadu','India','9876500017','homecomforts@gmail.com'),
('Furniture World','Surat','Gujarat','India','9876500018','furnitureworld@gmail.com'),
('Fresh Basket','Vijayawada','Andhra Pradesh','India','9876500019','freshbasket@gmail.com'),
('Fit Zone','Kochi','Kerala','India','9876500020','fitzone@gmail.com');
 
--  3. Insert Products
INSERT INTO Products
(ProductName,CategoryID,SupplierID,Brand,CostPrice,SellingPrice,LaunchDate,Rating)
VALUES('iPhone 15',1,1,'Apple',60000,69999,'2025-01-10',4.8),
('Samsung Galaxy S25',1,2,'Samsung',45000,54999,'2025-02-15',4.7),
('OnePlus 13',1,2,'OnePlus',35000,42999,'2025-03-20',4.6),
('Dell Inspiron Laptop',2,1,'Dell',55000,65000,'2025-01-12',4.5),
('HP Pavilion Laptop',2,3,'HP',50000,62000,'2025-02-10',4.4),
('Wireless Mouse',3,3,'Logitech',700,1200,'2025-01-05',4.3),
('Bluetooth Headphones',3,2,'Sony',4000,6500,'2025-03-01',4.6),
('Mens Casual Shirt',4,4,'Peter England',900,1500,'2025-02-01',4.2),
('Mens Jeans',4,5,'Levis',1500,2500,'2025-01-20',4.5),
('Womens Kurti',5,5,'Biba',800,1400,'2025-02-14',4.4),
('Womens Handbag',5,4,'Lavie',1200,2200,'2025-03-05',4.3),
('Python Programming Book',6,6,'Wiley',300,600,'2025-01-15',4.7),
('Data Science Book',6,6,'McGraw Hill',400,800,'2025-02-18',4.6),
('Washing Machine',7,7,'LG',25000,35000,'2025-01-25',4.5),
('Microwave Oven',7,7,'Samsung',8000,12000,'2025-03-10',4.4),
('Office Chair',8,8,'Godrej',5000,8000,'2025-02-20',4.5),
('Study Table',8,8,'Nilkamal',4000,6500,'2025-03-12',4.2),
('Rice 25 Kg',9,9,'India Gate',1200,1500,'2025-01-30',4.6),
('Protein Powder',10,10,'MuscleBlaze',1500,2200,'2025-02-28',4.5),
('Yoga Mat',10,10,'Decathlon',500,900,'2025-03-15',4.4);

-- 4. Insert Inventory
INSERT INTO Inventory
(ProductID,Warehouse,StockAvailable,ReorderLevel,LastUpdated)
VALUES (1,'Bangalore Warehouse',50,10,'2026-07-01'),
(2,'Hyderabad Warehouse',80,15,'2026-07-01'),
(3,'Delhi Warehouse',70,10,'2026-07-01'),
(4,'Bangalore Warehouse',40,5,'2026-07-01'),
(5,'Delhi Warehouse',60,10,'2026-07-01'),
(6,'Hyderabad Warehouse',150,20,'2026-07-01'),
(7,'Mumbai Warehouse',100,15,'2026-07-01'),
(8,'Ahmedabad Warehouse',120,20,'2026-07-01'),
(9,'Mumbai Warehouse',90,15,'2026-07-01'),
(10,'Ahmedabad Warehouse',100,20,'2026-07-01'),
(11,'Mumbai Warehouse',75,10,'2026-07-01'),
(12,'Pune Warehouse',200,30,'2026-07-01'),
(13,'Pune Warehouse',150,20,'2026-07-01'),
(14,'Chennai Warehouse',45,5,'2026-07-01'),
(15,'Chennai Warehouse',70,10,'2026-07-01'),
(16,'Surat Warehouse',60,10,'2026-07-01'),
(17,'Surat Warehouse',80,15,'2026-07-01'),
(18,'Vijayawada Warehouse',300,50,'2026-07-01'),
(19,'Kochi Warehouse',100,20,'2026-07-01'),
(20,'Kochi Warehouse',120,20,'2026-07-01');

SELECT * FROM Categories;
SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Inventory;

--  customers.sql
-- 1. insert customers 
INSERT INTO customers
(firstName, lastName, Gender, DOB, Email, Phone, RegistrationDate)
VALUES 
('Aarav','Patel','Male','1998-05-12','aarav.patel@gmail.com','9000000001','2025-01-10'),
('Priya','Sharma','Female','1996-08-20','priya.sharma@gmail.com','9000000002','2025-01-15'),
('Rahul','Mehta','Male','1995-03-25','rahul.mehta@gmail.com','9000000003','2025-02-05'),
('Sneha','Reddy','Female','1999-11-10','sneha.reddy@gmail.com','9000000004','2025-02-12'),
('Vikram','Singh','Male','1994-07-18','vikram.singh@gmail.com','9000000005','2025-02-20'),
('Neha','Joshi','Female','1997-01-22','neha.joshi@gmail.com','9000000006','2025-03-01'),
('Harsh','Shah','Male','1996-09-15','harsh.shah@gmail.com','9000000007','2025-03-10'),
('Kavya','Nair','Female','1998-12-05','kavya.nair@gmail.com','9000000008','2025-03-15'),
('Rohan','Gupta','Male','1995-06-30','rohan.gupta@gmail.com','9000000009','2025-03-20'),
('Ananya','Iyer','Female','2000-04-14','ananya.iyer@gmail.com','9000000010','2025-03-25'),
('Manish','Verma','Male','1993-02-11','manish.verma@gmail.com','9000000011','2025-04-01'),
('Pooja','Desai','Female','1997-07-19','pooja.desai@gmail.com','9000000012','2025-04-05'),
('Karan','Malhotra','Male','1994-10-09','karan.malhotra@gmail.com','9000000013','2025-04-10'),
('Divya','Rao','Female','1999-03-16','divya.rao@gmail.com','9000000014','2025-04-15'),
('Siddharth','Kulkarni','Male','1996-11-21','siddharth.k@gmail.com','9000000015','2025-04-20'),
('Meera','Kapoor','Female','1998-06-08','meera.kapoor@gmail.com','9000000016','2025-05-01'),
('Arjun','Mishra','Male','1995-12-25','arjun.mishra@gmail.com','9000000017','2025-05-05'),
('Isha','Patil','Female','2001-02-18','isha.patil@gmail.com','9000000018','2025-05-10'),
('Nitin','Yadav','Male','1993-09-28','nitin.yadav@gmail.com','9000000019','2025-05-15'),
('Riya','Choudhary','Female','1999-05-30','riya.choudhary@gmail.com','9000000020','2025-05-20');

-- 2. insert customer address
INSERT INTO Addresses(customerid,HouseNo,Street,City,State,Country,Pincode)
VALUES(1,'12A','MG Road','Ahmedabad','Gujarat','India','380001'),
(2,'45B','Park Street','Kolkata','West Bengal','India','700016'),
(3,'21C','FC Road','Pune','Maharashtra','India','411005'),
(4,'33D','Banjara Hills','Hyderabad','Telangana','India','500034'),
(5,'18A','Connaught Place','Delhi','Delhi','India','110001'),
(6,'25B','Anna Nagar','Chennai','Tamil Nadu','India','600040'),
(7,'19C','CG Road','Ahmedabad','Gujarat','India','380009'),
(8,'55D','MG Road','Kochi','Kerala','India','682016'),
(9,'10A','Hitech City','Hyderabad','Telangana','India','500081'),
(10,'77B','Indiranagar','Bangalore','Karnataka','India','560038'),
(11,'90C','Vashi','Mumbai','Maharashtra','India','400703'),
(12,'22D','Navrangpura','Ahmedabad','Gujarat','India','380015'),
(13,'66A','Sector 18','Noida','Uttar Pradesh','India','201301'),
(14,'31B','Madhapur','Hyderabad','Telangana','India','500081'),
(15,'44C','Shivaji Nagar','Pune','Maharashtra','India','411016'),
(16,'28D','Andheri West','Mumbai','Maharashtra','India','400053'),
(17,'15A','Vijay Nagar','Indore','Madhya Pradesh','India','452010'),
(18,'62B','Kothrud','Pune','Maharashtra','India','411038'),
(19,'80C','Gomti Nagar','Lucknow','Uttar Pradesh','India','226010'),
(20,'11D','Salt Lake','Kolkata','West Bengal','India','700091');

select * from customers;
select * from Addresses;

select customerid, concat(firstName,'',lastName) as customerName,
Email, RegistrationDate
from customers;

select 
c.firstName,c.lastName,a.City,a.State
from customers c join Addresses a
on c.customerid = a.customerid;

-- insert order.sql
 
INSERT INTO Orders
(customerid, OrderDate, OrderStatus, OrderTotal, CouponCode)
VALUES
-- Original 20 orders
(1,'2026-01-05','Delivered',72000,'NEW10'),
(2,'2026-01-08','Delivered',55000,NULL),
(3,'2026-01-12','Shipped',43000,'SAVE5'),
(4,'2026-01-15','Delivered',15000,NULL),
(5,'2026-01-18','Cancelled',65000,'WELCOME'),
(6,'2026-01-20','Delivered',2500,NULL),
(7,'2026-01-25','Delivered',8000,'FEST10'),
(8,'2026-02-02','Delivered',35000,NULL),
(9,'2026-02-05','Pending',12000,NULL),
(10,'2026-02-08','Delivered',2200,'NEWUSER'),
(11,'2026-02-12','Delivered',6000,NULL),
(12,'2026-02-15','Shipped',9000,'BOOK10'),
(13,'2026-02-18','Delivered',70000,NULL),
(14,'2026-02-20','Returned',1400,NULL),
(15,'2026-02-25','Delivered',6500,'SALE20'),
(16,'2026-03-01','Delivered',35000,NULL),
(17,'2026-03-05','Cancelled',2200,NULL),
(18,'2026-03-10','Delivered',1500,NULL),
(19,'2026-03-15','Shipped',22000,'FIT10'),
(20,'2026-03-20','Delivered',900,NULL),

-- Additional 100 orders
(1,'2026-03-22','Delivered',12500,'NEW10'),
(2,'2026-03-24','Shipped',8500,'SAVE5'),
(3,'2026-03-26','Delivered',4500,NULL),
(4,'2026-03-28','Pending',18000,'WELCOME'),
(5,'2026-03-30','Delivered',32000,'FEST10'),
(6,'2026-04-01','Delivered',7500,NULL),
(7,'2026-04-03','Cancelled',12000,'SALE20'),
(8,'2026-04-05','Delivered',5500,NULL),
(9,'2026-04-07','Shipped',24000,'NEWUSER'),
(10,'2026-04-09','Delivered',16000,NULL),

(11,'2026-04-11','Delivered',28000,'BOOK10'),
(12,'2026-04-13','Returned',3500,NULL),
(13,'2026-04-15','Delivered',42000,'NEW10'),
(14,'2026-04-17','Pending',9500,NULL),
(15,'2026-04-19','Delivered',1800,'SAVE5'),
(16,'2026-04-21','Shipped',19500,NULL),
(17,'2026-04-23','Delivered',6500,'FIT10'),
(18,'2026-04-25','Delivered',11000,NULL),
(19,'2026-04-27','Cancelled',22000,'WELCOME'),
(20,'2026-04-29','Delivered',8500,NULL),

(1,'2026-05-01','Delivered',45000,'FEST10'),
(2,'2026-05-03','Pending',6500,NULL),
(3,'2026-05-05','Delivered',2200,'NEWUSER'),
(4,'2026-05-07','Shipped',14500,NULL),
(5,'2026-05-09','Delivered',38000,'SALE20'),
(6,'2026-05-11','Returned',2800,NULL),
(7,'2026-05-13','Delivered',9500,'NEW10'),
(8,'2026-05-15','Delivered',27000,NULL),
(9,'2026-05-17','Cancelled',7500,'SAVE5'),
(10,'2026-05-19','Delivered',12500,NULL),

(11,'2026-05-21','Shipped',32000,'BOOK10'),
(12,'2026-05-23','Delivered',5500,NULL),
(13,'2026-05-25','Pending',18500,'WELCOME'),
(14,'2026-05-27','Delivered',4200,NULL),
(15,'2026-05-29','Delivered',65000,'FEST10'),
(16,'2026-05-31','Cancelled',9000,NULL),
(17,'2026-06-02','Delivered',15500,'FIT10'),
(18,'2026-06-04','Shipped',28000,NULL),
(19,'2026-06-06','Delivered',3500,'NEWUSER'),
(20,'2026-06-08','Delivered',19500,NULL),

(1,'2026-06-10','Shipped',22000,'SAVE5'),
(2,'2026-06-12','Delivered',7500,NULL),
(3,'2026-06-14','Returned',4500,'SALE20'),
(4,'2026-06-16','Delivered',33000,NULL),
(5,'2026-06-18','Pending',12000,'NEW10'),
(6,'2026-06-20','Delivered',8500,NULL),
(7,'2026-06-22','Delivered',17500,'WELCOME'),
(8,'2026-06-24','Cancelled',6500,NULL),
(9,'2026-06-26','Delivered',48000,'FEST10'),
(10,'2026-06-28','Shipped',9500,NULL),

(11,'2026-01-10','Delivered',12500,'NEWUSER'),
(12,'2026-01-14','Delivered',28000,NULL),
(13,'2026-01-19','Shipped',5500,'BOOK10'),
(14,'2026-01-23','Delivered',16500,NULL),
(15,'2026-01-28','Pending',7500,'SAVE5'),
(16,'2026-02-04','Delivered',42000,NULL),
(17,'2026-02-09','Returned',3200,'FIT10'),
(18,'2026-02-14','Delivered',8500,NULL),
(19,'2026-02-19','Cancelled',14500,'WELCOME'),
(20,'2026-02-24','Delivered',23000,NULL),

(1,'2026-03-02','Delivered',6500,'SALE20'),
(2,'2026-03-07','Shipped',18500,NULL),
(3,'2026-03-12','Delivered',35000,'FEST10'),
(4,'2026-03-17','Returned',2500,NULL),
(5,'2026-03-22','Delivered',9500,'NEWUSER'),
(6,'2026-03-27','Pending',22000,NULL),
(7,'2026-04-02','Delivered',55000,'NEW10'),
(8,'2026-04-07','Shipped',7800,NULL),
(9,'2026-04-12','Delivered',13500,'SAVE5'),
(10,'2026-04-17','Cancelled',4200,NULL),

(11,'2026-04-22','Delivered',19000,'WELCOME'),
(12,'2026-04-27','Delivered',65000,NULL),
(13,'2026-05-02','Shipped',11500,'BOOK10'),
(14,'2026-05-07','Delivered',8500,NULL),
(15,'2026-05-12','Pending',32000,'FEST10'),
(16,'2026-05-17','Delivered',4500,NULL),
(17,'2026-05-22','Cancelled',17500,'FIT10'),
(18,'2026-05-27','Delivered',28000,NULL),
(19,'2026-06-01','Shipped',9500,'NEWUSER'),
(20,'2026-06-06','Delivered',12500,NULL),

(1,'2026-06-11','Delivered',38000,'SALE20'),
(2,'2026-06-16','Returned',5500,NULL),
(3,'2026-06-21','Delivered',14500,'NEW10'),
(4,'2026-06-26','Shipped',22000,NULL),
(5,'2026-06-30','Delivered',8500,'SAVE5'),
(6,'2026-01-12','Delivered',19500,NULL),
(7,'2026-02-16','Pending',4500,'WELCOME'),
(8,'2026-03-18','Delivered',65000,NULL),
(9,'2026-04-20','Shipped',12000,'FEST10'),
(10,'2026-05-24','Delivered',27500,NULL);

select * from Orders;
-- BASIC ANALYSIS
-- 1. TOTAL REVENUE 
 select sum(OrderTotal) as Total_Revenue
 from Orders
 where OrderStatus = 'Delivered';
 
--  2. Number of Orders by Status
select OrderStatus, count(*) as Number_of_orders
from Orders
group by OrderStatus;

-- 3. Monthly Sales
select date_format(OrderDate, '%m-%y') as month,
sum(OrderTotal) as Total_Sales
from Orders
where OrderStatus = 'Delivered'
group by month
order by month;

-- 4. Top Customers by Spending
select c.customerid, c.firstName, c.lastName, sum(OrderTotal) as Total_Spends
from customers c
join Orders o
on c.customerid = o.customerid
where o.OrderStatus = 'Delivered'
group by c.customerid
order by Total_Spends desc;

-- 5. Orders with Customer Details
select o.OrderID, concat(c.firstName,' ',c.lastName) as FullName, o.OrderDate, o.OrderStatus, o.OrderTotal
from Orders o
join customers c
on o.customerid = c.customerid
order by OrderID;

-- insert order items from orders
INSERT INTO OrderItems
(OrderID, ProductID, Quantity, UnitPrice, Discount, GST, TotalPrice)
VALUES
(1,1,1,67796.61,6779.66,10983.05,72000.00),
(2,2,1,46610.17,0.00,8389.83,55000.00),
(3,3,1,38358.61,1917.93,6559.32,43000.00),
(4,4,1,12711.86,0.00,2288.14,15000.00),
(5,5,1,61205.27,6120.53,9915.25,65000.00),
(6,6,1,2118.64,0.00,381.36,2500.00),
(7,7,1,7532.96,753.30,1220.34,8000.00),
(8,8,1,29661.02,0.00,5338.98,35000.00),
(9,9,1,10169.49,0.00,1830.51,12000.00),
(10,10,1,2071.56,207.16,335.59,2200.00),
(11,11,1,5084.75,0.00,915.25,6000.00),
(12,12,1,8474.58,847.46,1372.88,9000.00),
(13,13,1,59322.03,0.00,10677.97,70000.00),
(14,14,1,1186.44,0.00,213.56,1400.00),
(15,15,1,6885.59,1377.12,991.53,6500.00),
(16,16,1,29661.02,0.00,5338.98,35000.00),
(17,17,1,1864.41,0.00,335.59,2200.00),
(18,18,1,1271.19,0.00,228.81,1500.00),
(19,19,1,20715.63,2071.56,3355.93,22000.00),
(20,20,1,762.71,0.00,137.29,900.00),
(21,1,1,11770.24,1177.02,1906.78,12500.00),
(22,2,1,7582.52,379.13,1296.61,8500.00),
(23,3,1,3813.56,0.00,686.44,4500.00),
(24,4,1,16949.15,1694.92,2745.76,18000.00),
(25,5,1,30131.83,3013.18,4881.36,32000.00),
(26,6,1,6355.93,0.00,1144.07,7500.00),
(27,7,1,12711.86,2542.37,1830.51,12000.00),
(28,8,1,4661.02,0.00,838.98,5500.00),
(29,9,1,22598.87,2259.89,3661.02,24000.00),
(30,10,1,13559.32,0.00,2440.68,16000.00),
(31,11,1,26365.35,2636.53,4271.19,28000.00),
(32,12,1,2966.10,0.00,533.90,3500.00),
(33,13,1,39548.02,3954.80,6406.78,42000.00),
(34,14,1,8050.85,0.00,1449.15,9500.00),
(35,15,1,1605.71,80.29,274.58,1800.00),
(36,16,1,16525.42,0.00,2974.58,19500.00),
(37,17,1,6120.53,612.05,991.53,6500.00),
(38,18,1,9322.03,0.00,1677.97,11000.00),
(39,19,1,20715.63,2071.56,3355.93,22000.00),
(40,20,1,7203.39,0.00,1296.61,8500.00),
(41,1,1,42372.88,4237.29,6864.41,45000.00),
(42,2,1,5508.47,0.00,991.53,6500.00),
(43,3,1,2071.56,207.16,335.59,2200.00),
(44,4,1,12288.14,0.00,2211.86,14500.00),
(45,5,1,40254.24,8050.85,5796.61,38000.00),
(46,6,1,2372.88,0.00,427.12,2800.00),
(47,7,1,8945.39,894.54,1449.15,9500.00),
(48,8,1,22881.36,0.00,4118.64,27000.00),
(49,9,1,6690.45,334.52,1144.07,7500.00),
(50,10,1,10593.22,0.00,1906.78,12500.00),
(51,11,1,30131.83,3013.18,4881.36,32000.00),
(52,12,1,4661.02,0.00,838.98,5500.00),
(53,13,1,17419.96,1742.00,2822.03,18500.00),
(54,14,1,3559.32,0.00,640.68,4200.00),
(55,15,1,61205.27,6120.53,9915.25,65000.00),
(56,16,1,7627.12,0.00,1372.88,9000.00),
(57,17,1,14595.10,1459.51,2364.41,15500.00),
(58,18,1,23728.81,0.00,4271.19,28000.00),
(59,19,1,3295.67,329.57,533.90,3500.00),
(60,20,1,16525.42,0.00,2974.58,19500.00),
(61,1,1,19625.33,981.27,3355.93,22000.00),
(62,2,1,6355.93,0.00,1144.07,7500.00),
(63,3,1,4766.95,953.39,686.44,4500.00),
(64,4,1,27966.10,0.00,5033.90,33000.00),
(65,5,1,11299.44,1129.94,1830.51,12000.00),
(66,6,1,7203.39,0.00,1296.61,8500.00),
(67,7,1,16478.34,1647.83,2669.49,17500.00),
(68,8,1,5508.47,0.00,991.53,6500.00),
(69,9,1,45197.74,4519.77,7322.03,48000.00),
(70,10,1,8050.85,0.00,1449.15,9500.00),
(71,11,1,11770.24,1177.02,1906.78,12500.00),
(72,12,1,23728.81,0.00,4271.19,28000.00),
(73,13,1,5178.91,517.89,838.98,5500.00),
(74,14,1,13983.05,0.00,2516.95,16500.00),
(75,15,1,6690.45,334.52,1144.07,7500.00),
(76,16,1,35593.22,0.00,6406.78,42000.00),
(77,17,1,3013.18,301.32,488.14,3200.00),
(78,18,1,7203.39,0.00,1296.61,8500.00),
(79,19,1,13653.48,1365.35,2211.86,14500.00),
(80,20,1,19491.53,0.00,3508.47,23000.00),
(81,1,1,6885.59,1377.12,991.53,6500.00),
(82,2,1,15677.97,0.00,2822.03,18500.00),
(83,3,1,32956.69,3295.67,5338.98,35000.00),
(84,4,1,2118.64,0.00,381.36,2500.00),
(85,5,1,8945.39,894.54,1449.15,9500.00),
(86,6,1,18644.07,0.00,3355.93,22000.00),
(87,7,1,51789.08,5178.91,8389.83,55000.00),
(88,8,1,6610.17,0.00,1189.83,7800.00),
(89,9,1,12042.82,602.14,2059.32,13500.00),
(90,10,1,3559.32,0.00,640.68,4200.00),
(91,11,1,17890.77,1789.08,2898.31,19000.00),
(92,12,1,55084.75,0.00,9915.25,65000.00),
(93,13,1,10828.63,1082.86,1754.24,11500.00),
(94,14,1,7203.39,0.00,1296.61,8500.00),
(95,15,1,30131.83,3013.18,4881.36,32000.00),
(96,16,1,3813.56,0.00,686.44,4500.00),
(97,17,1,16478.34,1647.83,2669.49,17500.00),
(98,18,1,23728.81,0.00,4271.19,28000.00),
(99,19,1,8945.39,894.54,1449.15,9500.00),
(100,20,1,10593.22,0.00,1906.78,12500.00),
(101,1,1,40254.24,8050.85,5796.61,38000.00),
(102,2,1,4661.02,0.00,838.98,5500.00),
(103,3,1,13653.48,1365.35,2211.86,14500.00),
(104,4,1,18644.07,0.00,3355.93,22000.00),
(105,5,1,7582.52,379.13,1296.61,8500.00),
(106,6,1,16525.42,0.00,2974.58,19500.00),
(107,7,1,4237.29,423.73,686.44,4500.00),
(108,8,1,55084.75,0.00,9915.25,65000.00),
(109,9,1,11299.44,1129.94,1830.51,12000.00),
(110,10,1,23305.08,0.00,4194.92,27500.00);
							

select * from OrderItems;
 
-- Analytics Queries 
-- 1. Best Selling Products
select p.ProductName, sum(oi.Quantity) as Total_Sold
from Products p
join OrderItems oi
on p.ProductID = oi.ProductID
group by p.ProductName
order by Total_Sold desc;

-- 2. Product Revenue
select p.ProductName,
sum(oi.TotalPrice) as Revenue
from Products p
join OrderItems oi
ON p.ProductID=oi.ProductID
group by p.ProductName
order by Revenue desc;

-- 3. Category Wise Sales
select c.CategoryName, sum(oi.TotalPrice) as Sales
from OrderItems oi
join Products p
on oi.ProductID = p.ProductID
join Categories c
on c.CategoryID = p.CategoryID
group by c.CategoryName
order by Sales desc;

-- 4. Average Selling Price of products
select p.ProductName, avg(oi.UnitPrice) as Avg_Selling_Price
from Products p 
join OrderItems oi
on p.ProductID = oi.ProductID
group by p.ProductName
order by Avg_Selling_Price desc;

-- 5. Discount Analysis
select p.ProductName, sum(oi.Discount) as Total_Discount
from Products p
join OrderItems oi
on p.ProductID = oi.ProductID
Group by p.ProductName
order by Total_Discount desc;

-- insert payment records

INSERT INTO Payments
(OrderID, PaymentMode, PaymentDate, PaymentStatus, TransactionRef)
VALUES

(1,'Credit Card','2026-01-05','Success','TXN10001'),
(2,'UPI','2026-01-08','Success','TXN10002'),
(3,'Debit Card','2026-01-12','Success','TXN10003'),
(4,'UPI','2026-01-15','Success','TXN10004'),
(5,'Credit Card','2026-01-18','Failed','TXN10005'),
(6,'Cash on Delivery','2026-01-20','Success','TXN10006'),
(7,'Wallet','2026-01-25','Success','TXN10007'),
(8,'UPI','2026-02-02','Success','TXN10008'),
(9,'Credit Card','2026-02-05','Pending','TXN10009'),
(10,'UPI','2026-02-08','Success','TXN10010'),
(11,'Debit Card','2026-02-12','Success','TXN10011'),
(12,'UPI','2026-02-15','Success','TXN10012'),
(13,'Credit Card','2026-02-18','Success','TXN10013'),
(14,'Cash on Delivery','2026-02-20','Success','TXN10014'),
(15,'UPI','2026-02-25','Success','TXN10015'),
(16,'Debit Card','2026-03-01','Success','TXN10016'),
(17,'Credit Card','2026-03-05','Failed','TXN10017'),
(18,'UPI','2026-03-10','Success','TXN10018'),
(19,'Wallet','2026-03-15','Success','TXN10019'),
(20,'Cash on Delivery','2026-03-20','Success','TXN10020'),

(21,'UPI','2026-03-25','Success','TXN10021'),
(22,'Credit Card','2026-04-01','Success','TXN10022'),
(23,'Debit Card','2026-04-05','Pending','TXN10023'),
(24,'UPI','2026-04-10','Success','TXN10024'),
(25,'Wallet','2026-04-15','Success','TXN10025'),
(26,'Cash on Delivery','2026-04-18','Success','TXN10026'),
(27,'UPI','2026-04-20','Failed','TXN10027'),
(28,'Credit Card','2026-04-25','Success','TXN10028'),
(29,'UPI','2026-05-01','Success','TXN10029'),
(30,'Debit Card','2026-05-05','Failed','TXN10030'),

(31,'Credit Card','2026-05-10','Success','TXN10031'),
(32,'UPI','2026-05-15','Success','TXN10032'),
(33,'Credit Card','2026-05-20','Success','TXN10033'),
(34,'Wallet','2026-05-25','Success','TXN10034'),
(35,'UPI','2026-06-01','Success','TXN10035'),
(36,'Debit Card','2026-06-05','Pending','TXN10036'),
(37,'Cash on Delivery','2026-06-10','Success','TXN10037'),
(38,'UPI','2026-06-15','Success','TXN10038'),
(39,'Wallet','2026-06-20','Success','TXN10039'),
(40,'UPI','2026-06-25','Success','TXN10040'),

(41,'Credit Card','2026-03-22','Success','TXN10041'),
(42,'UPI','2026-03-24','Success','TXN10042'),
(43,'Debit Card','2026-03-26','Success','TXN10043'),
(44,'Wallet','2026-03-28','Pending','TXN10044'),
(45,'Cash on Delivery','2026-03-30','Success','TXN10045'),
(46,'UPI','2026-04-01','Success','TXN10046'),
(47,'Credit Card','2026-04-03','Failed','TXN10047'),
(48,'Debit Card','2026-04-05','Success','TXN10048'),
(49,'Wallet','2026-04-07','Success','TXN10049'),
(50,'UPI','2026-04-09','Success','TXN10050'),

(51,'Credit Card','2026-04-11','Success','TXN10051'),
(52,'UPI','2026-04-13','Success','TXN10052'),
(53,'Debit Card','2026-04-15','Pending','TXN10053'),
(54,'Wallet','2026-04-17','Success','TXN10054'),
(55,'Cash on Delivery','2026-04-19','Success','TXN10055'),
(56,'UPI','2026-04-21','Success','TXN10056'),
(57,'Credit Card','2026-04-23','Failed','TXN10057'),
(58,'Debit Card','2026-04-25','Success','TXN10058'),
(59,'Wallet','2026-04-27','Success','TXN10059'),
(60,'UPI','2026-04-29','Success','TXN10060'),

(61,'Credit Card','2026-05-01','Success','TXN10061'),
(62,'UPI','2026-05-03','Pending','TXN10062'),
(63,'Debit Card','2026-05-05','Success','TXN10063'),
(64,'Wallet','2026-05-07','Success','TXN10064'),
(65,'Cash on Delivery','2026-05-09','Success','TXN10065'),
(66,'UPI','2026-05-11','Success','TXN10066'),
(67,'Credit Card','2026-05-13','Failed','TXN10067'),
(68,'Debit Card','2026-05-15','Success','TXN10068'),
(69,'Wallet','2026-05-17','Success','TXN10069'),
(70,'UPI','2026-05-19','Success','TXN10070'),

(71,'Credit Card','2026-05-21','Success','TXN10071'),
(72,'UPI','2026-05-23','Success','TXN10072'),
(73,'Debit Card','2026-05-25','Pending','TXN10073'),
(74,'Wallet','2026-05-27','Success','TXN10074'),
(75,'Cash on Delivery','2026-05-29','Success','TXN10075'),
(76,'UPI','2026-05-31','Success','TXN10076'),
(77,'Credit Card','2026-06-02','Failed','TXN10077'),
(78,'Debit Card','2026-06-04','Success','TXN10078'),
(79,'Wallet','2026-06-06','Success','TXN10079'),
(80,'UPI','2026-06-08','Success','TXN10080'),

(81,'Credit Card','2026-06-10','Success','TXN10081'),
(82,'UPI','2026-06-12','Success','TXN10082'),
(83,'Debit Card','2026-06-14','Failed','TXN10083'),
(84,'Wallet','2026-06-16','Success','TXN10084'),
(85,'Cash on Delivery','2026-06-18','Pending','TXN10085'),
(86,'UPI','2026-06-20','Success','TXN10086'),
(87,'Credit Card','2026-06-22','Success','TXN10087'),
(88,'Debit Card','2026-06-24','Success','TXN10088'),
(89,'Wallet','2026-06-26','Success','TXN10089'),
(90,'UPI','2026-06-28','Success','TXN10090'),

(91,'Credit Card','2026-01-10','Success','TXN10091'),
(92,'UPI','2026-01-14','Success','TXN10092'),
(93,'Debit Card','2026-01-19','Success','TXN10093'),
(94,'Wallet','2026-01-23','Success','TXN10094'),
(95,'Cash on Delivery','2026-01-28','Pending','TXN10095'),
(96,'UPI','2026-02-04','Success','TXN10096'),
(97,'Credit Card','2026-02-09','Failed','TXN10097'),
(98,'Debit Card','2026-02-14','Success','TXN10098'),
(99,'Wallet','2026-02-19','Success','TXN10099'),
(100,'UPI','2026-02-24','Success','TXN10100'),

(101,'Credit Card','2026-03-02','Success','TXN10101'),
(102,'UPI','2026-03-07','Success','TXN10102'),
(103,'Debit Card','2026-03-12','Success','TXN10103'),
(104,'Wallet','2026-03-17','Failed','TXN10104'),
(105,'Cash on Delivery','2026-03-22','Success','TXN10105'),
(106,'UPI','2026-03-27','Pending','TXN10106'),
(107,'Credit Card','2026-04-02','Success','TXN10107'),
(108,'Debit Card','2026-04-07','Success','TXN10108'),
(109,'Wallet','2026-04-12','Success','TXN10109'),
(110,'UPI','2026-04-17','Success','TXN10110');
 
 select * from payments;
 
--  Analytics Queries
-- 1. Payment Mode Popularity
select PaymentMode, count(*) as Total_Transcations
from Payments
group by PaymentMode
order by Total_Transcations desc;

-- 2. Payment Success Rate
select PaymentMode, PaymentStatus, count(PaymentStatus) as count
from payments
group by PaymentMode, PaymentStatus
order by count desc;

-- 3. Failed Payment Transactions
select p.paymentID, o.orderID, p.paymentmode,p.paymentstatus
from payments p
join orders o
on p.orderID = o.orderid
where p.paymentstatus='Failed';

-- 4. Revenue by Payment Method
select p.paymentMode, sum(o.OrderTotal) as Revenue
from payments p
join orders o
on p.orderid = o.orderid
where paymentstatus = 'success'
group by paymentmode
order by Revenue desc;

-- 5. Monthly Payment Trend
select 
month(paymentdate) as months, count(*) as Transactions
from payments
where paymentstatus = 'success'
group by months
order by months;

--  insert shipments records

INSERT INTO Shipments
(OrderID, Courier, TrackingNumber, ShipmentDate, DeliveryDate, DeliveryStatus)
VALUES

-- Orders 1-20
(1,'BlueDart','BD100001','2026-01-06','2026-01-10','Delivered'),
(2,'Delhivery','DL100002','2026-01-09','2026-01-13','Delivered'),
(3,'DTDC','DT100003','2026-01-13',NULL,'In Transit'),
(4,'BlueDart','BD100004','2026-01-16','2026-01-20','Delivered'),
(5,'Delhivery','DL100005','2026-01-19',NULL,'Cancelled'),
(6,'Amazon Logistics','AM100006','2026-01-21','2026-01-23','Delivered'),
(7,'DTDC','DT100007','2026-01-26','2026-01-30','Delivered'),
(8,'BlueDart','BD100008','2026-02-03','2026-02-07','Delivered'),
(9,'Delhivery','DL100009','2026-02-06',NULL,'Pending'),
(10,'Amazon Logistics','AM100010','2026-02-09','2026-02-12','Delivered'),

(11,'BlueDart','BD100011','2026-02-13','2026-02-17','Delivered'),
(12,'DTDC','DT100012','2026-02-16',NULL,'In Transit'),
(13,'Delhivery','DL100013','2026-02-19','2026-02-24','Delivered'),
(14,'Amazon Logistics','AM100014','2026-02-21',NULL,'Returned'),
(15,'BlueDart','BD100015','2026-02-26','2026-03-01','Delivered'),
(16,'Delhivery','DL100016','2026-03-02','2026-03-06','Delivered'),
(17,'DTDC','DT100017','2026-03-06',NULL,'Cancelled'),
(18,'Amazon Logistics','AM100018','2026-03-11','2026-03-13','Delivered'),
(19,'BlueDart','BD100019','2026-03-16','2026-03-21','Delivered'),
(20,'Delhivery','DL100020','2026-03-21','2026-03-24','Delivered'),

-- Orders 21-40
(21,'Amazon Logistics','AM100021','2026-03-26','2026-03-30','Delivered'),
(22,'BlueDart','BD100022','2026-04-02','2026-04-06','Delivered'),
(23,'DTDC','DT100023','2026-04-06',NULL,'Pending'),
(24,'Delhivery','DL100024','2026-04-11','2026-04-15','Delivered'),
(25,'Amazon Logistics','AM100025','2026-04-16','2026-04-20','Delivered'),
(26,'BlueDart','BD100026','2026-04-19','2026-04-22','Delivered'),
(27,'DTDC','DT100027','2026-04-21',NULL,'Returned'),
(28,'Delhivery','DL100028','2026-04-26','2026-04-30','Delivered'),
(29,'Amazon Logistics','AM100029','2026-05-02','2026-05-06','Delivered'),
(30,'BlueDart','BD100030','2026-05-06',NULL,'Cancelled'),

(31,'Delhivery','DL100031','2026-05-11','2026-05-15','Delivered'),
(32,'Amazon Logistics','AM100032','2026-05-16','2026-05-20','Delivered'),
(33,'BlueDart','BD100033','2026-05-21','2026-05-25','Delivered'),
(34,'DTDC','DT100034','2026-05-26','2026-05-30','Delivered'),
(35,'Delhivery','DL100035','2026-06-02','2026-06-06','Delivered'),
(36,'Amazon Logistics','AM100036','2026-06-06',NULL,'Pending'),
(37,'BlueDart','BD100037','2026-06-11','2026-06-14','Delivered'),
(38,'DTDC','DT100038','2026-06-16','2026-06-19','Delivered'),
(39,'Delhivery','DL100039','2026-06-21','2026-06-25','Delivered'),
(40,'Amazon Logistics','AM100040','2026-06-26','2026-06-29','Delivered'),

-- Orders 41-50
(41,'BlueDart','BD100041','2026-03-23','2026-03-27','Delivered'),
(42,'Delhivery','DL100042','2026-03-25',NULL,'In Transit'),
(43,'DTDC','DT100043','2026-03-27','2026-03-31','Delivered'),
(44,'Amazon Logistics','AM100044','2026-03-29',NULL,'Pending'),
(45,'BlueDart','BD100045','2026-03-31','2026-04-04','Delivered'),
(46,'Delhivery','DL100046','2026-04-02','2026-04-06','Delivered'),
(47,'DTDC','DT100047','2026-04-04',NULL,'Cancelled'),
(48,'Amazon Logistics','AM100048','2026-04-06','2026-04-09','Delivered'),
(49,'BlueDart','BD100049','2026-04-08',NULL,'In Transit'),
(50,'Delhivery','DL100050','2026-04-10','2026-04-14','Delivered'),

-- Orders 51-60
(51,'DTDC','DT100051','2026-04-12','2026-04-16','Delivered'),
(52,'Amazon Logistics','AM100052','2026-04-14',NULL,'Returned'),
(53,'BlueDart','BD100053','2026-04-16','2026-04-20','Delivered'),
(54,'Delhivery','DL100054','2026-04-18',NULL,'Pending'),
(55,'DTDC','DT100055','2026-04-20','2026-04-24','Delivered'),
(56,'Amazon Logistics','AM100056','2026-04-22',NULL,'In Transit'),
(57,'BlueDart','BD100057','2026-04-24','2026-04-28','Delivered'),
(58,'Delhivery','DL100058','2026-04-26','2026-04-30','Delivered'),
(59,'DTDC','DT100059','2026-04-28',NULL,'Cancelled'),
(60,'Amazon Logistics','AM100060','2026-04-30','2026-05-04','Delivered'),

-- Orders 61-70
(61,'BlueDart','BD100061','2026-05-02','2026-05-06','Delivered'),
(62,'Delhivery','DL100062','2026-05-04',NULL,'Pending'),
(63,'DTDC','DT100063','2026-05-06','2026-05-10','Delivered'),
(64,'Amazon Logistics','AM100064','2026-05-08',NULL,'In Transit'),
(65,'BlueDart','BD100065','2026-05-10','2026-05-14','Delivered'),
(66,'Delhivery','DL100066','2026-05-12',NULL,'Returned'),
(67,'DTDC','DT100067','2026-05-14','2026-05-18','Delivered'),
(68,'Amazon Logistics','AM100068','2026-05-16','2026-05-19','Delivered'),
(69,'BlueDart','BD100069','2026-05-18',NULL,'Cancelled'),
(70,'Delhivery','DL100070','2026-05-20','2026-05-24','Delivered'),

-- Orders 71-80
(71,'DTDC','DT100071','2026-05-22',NULL,'In Transit'),
(72,'Amazon Logistics','AM100072','2026-05-24','2026-05-27','Delivered'),
(73,'BlueDart','BD100073','2026-05-26',NULL,'Pending'),
(74,'Delhivery','DL100074','2026-05-28','2026-06-01','Delivered'),
(75,'DTDC','DT100075','2026-05-30','2026-06-03','Delivered'),
(76,'Amazon Logistics','AM100076','2026-06-01',NULL,'Cancelled'),
(77,'BlueDart','BD100077','2026-06-03','2026-06-07','Delivered'),
(78,'Delhivery','DL100078','2026-06-05',NULL,'In Transit'),
(79,'DTDC','DT100079','2026-06-07','2026-06-11','Delivered'),
(80,'Amazon Logistics','AM100080','2026-06-09','2026-06-12','Delivered'),

-- Orders 81-90
(81,'BlueDart','BD100081','2026-06-11',NULL,'In Transit'),
(82,'Delhivery','DL100082','2026-06-13','2026-06-17','Delivered'),
(83,'DTDC','DT100083','2026-06-15',NULL,'Returned'),
(84,'Amazon Logistics','AM100084','2026-06-17','2026-06-20','Delivered'),
(85,'BlueDart','BD100085','2026-06-19',NULL,'Pending'),
(86,'Delhivery','DL100086','2026-06-21','2026-06-25','Delivered'),
(87,'DTDC','DT100087','2026-06-23','2026-06-27','Delivered'),
(88,'Amazon Logistics','AM100088','2026-06-25',NULL,'Cancelled'),
(89,'BlueDart','BD100089','2026-06-27','2026-07-01','Delivered'),
(90,'Delhivery','DL100090','2026-06-29',NULL,'In Transit'),

-- Orders 91-100
(91,'DTDC','DT100091','2026-01-11','2026-01-15','Delivered'),
(92,'Amazon Logistics','AM100092','2026-01-15','2026-01-18','Delivered'),
(93,'BlueDart','BD100093','2026-01-20',NULL,'In Transit'),
(94,'Delhivery','DL100094','2026-01-24','2026-01-28','Delivered'),
(95,'DTDC','DT100095','2026-01-29',NULL,'Pending'),
(96,'Amazon Logistics','AM100096','2026-02-05','2026-02-08','Delivered'),
(97,'BlueDart','BD100097','2026-02-10',NULL,'Returned'),
(98,'Delhivery','DL100098','2026-02-15','2026-02-19','Delivered'),
(99,'DTDC','DT100099','2026-02-20',NULL,'Cancelled'),
(100,'Amazon Logistics','AM100100','2026-02-25','2026-03-01','Delivered'),

-- Orders 101-110
(101,'BlueDart','BD100101','2026-03-03','2026-03-07','Delivered'),
(102,'Delhivery','DL100102','2026-03-08',NULL,'In Transit'),
(103,'DTDC','DT100103','2026-03-13','2026-03-17','Delivered'),
(104,'Amazon Logistics','AM100104','2026-03-18',NULL,'Returned'),
(105,'BlueDart','BD100105','2026-03-23','2026-03-27','Delivered'),
(106,'Delhivery','DL100106','2026-03-28',NULL,'Pending'),
(107,'DTDC','DT100107','2026-04-03','2026-04-07','Delivered'),
(108,'Amazon Logistics','AM100108','2026-04-08',NULL,'In Transit'),
(109,'BlueDart','BD100109','2026-04-13','2026-04-17','Delivered'),
(110,'Delhivery','DL100110','2026-04-18',NULL,'Cancelled');

select * from shipments;

-- Analytics Queries
-- 1. Delivery Status Report
select deliverystatus, count(*) as Total_shipments
from shipments
group by deliverystatus;


-- 2. Courier Performance Analysis
select Courier,
count(*) as Total_orders,
sum(
case 
when DeliveryStatus = 'Delivered'
then 1
else 0
end) as Successful_Deliveries
from shipments
group by courier;

-- 3. Average Delivery Days
select avg(datediff(deliverydate,shipmentdate)) as Avg_delivery_days
from shipments
where deliverystatus = 'Delivered';

-- 4. Delayed Deliveries
select OrderID, Courier, ShipmentDate, DeliveryDate, datediff(deliverydate, shipmentdate) as Delivery_days
from shipments
where datediff(deliverydate, shipmentdate) > 4;

-- 5. Courier-wise Delivery Time 
select Courier, avg(datediff(DeliveryDate, ShipmentDate)) as Delivery_days
from shipments
where deliverydate is not null
group by Courier;

-- Insert Product Reviews records
INSERT INTO ProductReviews
(CustomerID, ProductID, Rating, ReviewText, ReviewDate)
VALUES
(1,1,5,'Excellent phone with amazing camera quality','2026-01-15'),
(2,2,4,'Good performance but slightly expensive','2026-01-20'),
(3,3,5,'Amazing speed and battery backup','2026-01-25'),
(4,8,4,'Comfortable shirt with good fabric','2026-01-28'),
(5,4,3,'Laptop performance is average','2026-02-02'),
(6,6,5,'Very useful wireless mouse','2026-02-05'),
(7,16,4,'Chair quality is good','2026-02-10'),
(8,14,5,'Washing machine works perfectly','2026-02-15'),
(9,15,4,'Good microwave oven','2026-02-20'),
(10,11,5,'Beautiful handbag design','2026-02-25'),

(11,12,5,'Very helpful programming book','2026-03-01'),
(12,13,4,'Good book for beginners','2026-03-05'),
(13,1,5,'Premium smartphone experience','2026-03-10'),
(14,10,4,'Nice design and quality','2026-03-15'),
(15,17,3,'Table quality can be improved','2026-03-20'),
(16,14,5,'Excellent home appliance','2026-03-25'),
(17,20,4,'Good yoga mat material','2026-04-01'),
(18,19,5,'Best fitness product','2026-04-05'),
(19,18,4,'Good quality rice','2026-04-10'),
(20,7,5,'Sound quality is excellent','2026-04-15'),

(1,4,4,'Laptop performance is satisfactory','2026-04-20'),
(2,6,5,'Affordable and useful product','2026-04-25'),
(3,9,4,'Jeans fitting is good','2026-05-01'),
(4,10,5,'Beautiful traditional wear','2026-05-05'),
(5,5,4,'Laptop display is very good','2026-05-10'),
(6,7,5,'Premium headphones','2026-05-15'),
(7,12,4,'Good programming reference','2026-05-20'),
(8,18,5,'Fresh and good quality','2026-05-25'),
(9,19,3,'Average product','2026-06-01'),
(10,20,4,'Comfortable for exercise','2026-06-05'),

(11,1,5,'Worth buying product','2026-06-10'),
(12,2,4,'Good smartphone','2026-06-15'),
(13,3,5,'Excellent value for money','2026-06-20'),
(14,11,4,'Stylish handbag','2026-06-22'),
(15,16,5,'Very comfortable chair','2026-06-25'),
(16,17,4,'Useful study table','2026-06-26'),
(17,15,3,'Works fine','2026-06-27'),
(18,8,5,'Great fabric quality','2026-06-28'),
(19,9,4,'Good jeans','2026-06-29'),
(20,13,5,'Excellent data science book','2026-06-30'),

(1,2,4,'Good battery life and smooth performance','2026-01-18'),
(2,3,5,'Excellent processor and fast performance','2026-01-22'),
(3,4,4,'Laptop is suitable for daily work','2026-01-29'),
(4,5,5,'Amazing display and overall performance','2026-02-04'),
(5,6,4,'Mouse is comfortable and easy to use','2026-02-08'),
(6,7,3,'Sound quality is average at high volume','2026-02-12'),
(7,8,5,'Excellent fabric and comfortable fitting','2026-02-18'),
(8,9,4,'Good fitting and stylish design','2026-02-22'),
(9,10,5,'Beautiful design and excellent quality','2026-02-26'),
(10,11,4,'Good handbag with enough storage space','2026-03-02'),

(11,13,5,'Very useful book with clear explanations','2026-03-06'),
(12,14,4,'Good washing machine with useful features','2026-03-12'),
(13,15,5,'Excellent microwave and easy operation','2026-03-18'),
(14,16,3,'Chair is comfortable but needs improvement','2026-03-22'),
(15,17,4,'Study table is strong and spacious','2026-03-28'),
(16,18,5,'Good quality and fresh product','2026-04-03'),
(17,19,4,'Useful fitness product for daily workouts','2026-04-08'),
(18,20,5,'Very comfortable and durable material','2026-04-12'),
(19,1,3,'Camera quality is good but battery is average','2026-04-18'),
(20,2,5,'Excellent smartphone with premium features','2026-04-22'),

(1,3,4,'Fast performance and good battery backup','2026-04-27'),
(2,5,3,'Laptop is good but slightly overpriced','2026-05-03'),
(3,7,5,'Excellent headphones with clear sound','2026-05-08'),
(4,9,3,'Product quality is average for the price','2026-05-13'),
(5,10,4,'Good traditional wear and attractive design','2026-05-18'),
(6,11,5,'Excellent handbag and premium finishing','2026-05-23'),
(7,13,4,'Helpful book for learning data analytics','2026-05-28'),
(8,15,3,'Microwave works well but heating is uneven','2026-06-02'),
(9,16,5,'Very comfortable and premium chair','2026-06-07'),
(10,17,4,'Good table with strong build quality','2026-06-12'),

(11,18,3,'Product is satisfactory but packaging was poor','2026-06-16'),
(12,19,5,'Excellent quality and worth the price','2026-06-19'),
(13,20,4,'Good quality material and comfortable design','2026-06-21'),
(14,1,5,'Amazing camera and excellent smartphone','2026-06-23'),
(15,2,3,'Average battery performance','2026-06-24'),
(16,4,5,'Excellent laptop for professional work','2026-06-26'),
(17,6,4,'Good wireless mouse with smooth operation','2026-06-27'),
(18,8,3,'Fabric quality is acceptable','2026-06-28'),
(19,12,5,'Excellent programming book for beginners','2026-06-29'),
(20,14,4,'Good appliance with useful features','2026-06-30');

select * from ProductReviews;

-- Analytics Queries
-- 1. Average Product Rating
select p.ProductID, p.ProductName, avg(pr.Rating) as Avg_Rating
from Products p
join ProductReviews pr
on p.ProductID = pr.ProductID
group by p.ProductID; 

-- 2. Top Rated Products
select p.productName, count(pr.ReviewID) as count, avg(pr.Rating) as Rating
from Products p
join ProductReviews pr
on p.ProductID = pr.ProductID
group by p.ProductName
order by Rating desc;

-- 3. Customer Review History
select concat(c.firstName,c.lastName) as CustomerName, p.ProductName, pr.Rating,pr.ReviewText
from ProductReviews pr
join customers c
on pr.customerID = c.customerID
join Products p
on pr.ProductID = p.ProductID;

-- 4. Rating Distribution
select Rating, count(*) as TotalReviews
from ProductReviews
group by Rating
order by Rating desc;

-- 5. Low Rated Products
select p.ProductName, avg(pr.Rating) as Rating
from ProductReviews pr
join Products p
group by p.ProductName;

-- insert discount table records
INSERT INTO Discounts
(ProductID, DiscountPercent, StartDate, EndDate)
VALUES
(1,10.00,'2026-01-01','2026-01-15'),
(2,15.00,'2026-01-10','2026-01-25'),
(3,5.00,'2026-02-01','2026-02-15'),
(4,12.00,'2026-02-10','2026-02-28'),
(5,8.00,'2026-03-01','2026-03-15'),
(6,20.00,'2026-03-05','2026-03-20'),
(7,15.00,'2026-03-10','2026-03-25'),
(8,10.00,'2026-04-01','2026-04-15'),
(9,25.00,'2026-04-05','2026-04-20'),
(10,15.00,'2026-04-10','2026-04-25'),
(11,20.00,'2026-05-01','2026-05-15'),
(12,10.00,'2026-05-05','2026-05-20'),
(13,15.00,'2026-05-10','2026-05-25'),
(14,12.00,'2026-05-15','2026-05-30'),
(15,18.00,'2026-06-01','2026-06-15'),
(16,20.00,'2026-06-05','2026-06-20'),
(17,15.00,'2026-06-10','2026-06-25'),
(18,8.00,'2026-06-15','2026-06-30'),
(19,25.00,'2026-06-20','2026-07-05'),
(20,30.00,'2026-06-25','2026-07-10');

-- Analytics Queries
-- 1. Products Currently on Discount
select p.ProductName, p.ProductID, d.DiscountPercent,d.StartDate,d.EndDate
from Discounts d
join  products p
on d.ProductID = p.ProductID;

-- 2. Highest Discount Products
select p.ProductName, d.DiscountPercent
from Discounts d
join Products p
on d.ProductID = p.ProductID
order by d.DiscountPercent desc;

-- 3. Average Discount by Category
select c.categoryName, avg(d.DiscountPercent) as Avg_Discount
from Discounts d
join Products p
on d.ProductID = p.ProductID
join Categories c 
on p.CategoryID = c.CategoryID
group by c.categoryName
order by Avg_Discount desc;

-- 4. Products with More Than 20% Discount
select p.ProductName, d.DiscountPercent 
from Discounts d 
join Products p
on d.ProductID = p.ProductID
where DiscountPercent > 20;

-- 5. Discount Campaign Duration
select p.ProductName, datediff(d.EndDate,d.StartDate) as CampaingDays
from Discounts d
join Products p
on d.ProductID = p.ProductID;

-- 6. Discount Impact Analysis
SELECT p.ProductName, p.SellingPrice, d.DiscountPercent,
(p.SellingPrice - (p.SellingPrice*d.DiscountPercent/100))
AS DiscountedPrice
FROM Products p
JOIN Discounts d
ON p.ProductID=d.ProductID
order by DiscountedPrice desc;

-- SECTION 1: BASIC SQL ANALYSIS
select * from products;

-- Display Products Above ₹10,000
select * from products
where SellingPrice > 10000;

-- Find Products Between ₹1000 and ₹5000
select productID, ProductName, Brand, SellingPrice
from products
where SellingPrice
between 1000 and 5000;

-- Find All Electronics Products
select ProductName
from Products
where CategoryId in (1,2,3);

-- Sort Products by Price
select ProductID, ProductName, SellingPrice
from Products
order by SellingPrice desc;

-- SECTION 2: CUSTOMER ANALYTICS
-- Total Number of Customers
select count(*) as TotalCustomers
from customers;

-- Customers Registered in 2025
select customerid, firstName, lastName, RegistrationDate
from customers
where year(RegistrationDate) = 2025;

-- Customers State Wise Count
select a.State, count(c.customerid) as Customers
from addresses a
join customers c
on a.customerid = c.customerid
group by a.state
order by Customers desc;

-- Gender Distribution
select * from customers;
select Gender, count(*) as Customers
from customers
group by Gender;

-- SECTION 3: ORDER ANALYTICS
-- Total Orders
select count(*) as TotalOrders
from Orders;


-- Orders by Status
select OrderStatus, count(*) as Orders
from Orders
group by OrderStatus;

-- Delivered Revenue
select OrderStatus, sum(OrderTotal) as Revenue
from orders
where OrderStatus = 'Delivered';

-- Average Order Value
select round(avg(OrderTotal),2) as Avg_Order_Value
from orders;

-- Highest Value Order
select * from orders
order by OrderTotal desc
limit 1;

-- SECTION 4: PRODUCT ANALYTICS
-- Product Sales Quantity
select p.ProductName, sum(oi.Quantity) as UnitsSold
from orderitems oi
join products p
on oi.productid = p.productid
group by p.ProductName;

-- Top 5 Selling Products
select p.ProductName, sum(oi.Quantity) as sales
from orderItems oi
join products p
on oi.productId = p.productID
group by p.ProductName
order by sales desc
limit 5;

-- Category Revenue
select c.CategoryName, sum(oi.TotalPrice) as Revenue
from Products p 
join OrderItems oi
on p.ProductID = oi.ProductID
join Categories c
on p.CategoryID = c.CategoryID
group by c.CategoryName
order by Revenue desc;

-- SECTION 5: PAYMENT ANALYTICS 
-- Payment Mode Usage
select PaymentMode, count(*) as TotalTransactions
from payments
group by PaymentMode
order by TotalTransactions desc;

-- Failed Payments-- 
select * from payments 
where PaymentStatus = 'Failed';

-- Payment Success Percentage
select (PaymentSuccess/TotalPayments)*100 as SuccessRate
from (
select sum(PaymentStatus = 'Success') as PaymentSuccess,
count(*) as TotalPayments
from payments)t;

-- SECTION 6: DELIVERY ANALYTICS
-- Average Delivery Time
select avg(datediff(DeliveryDate,ShipmentDate)) as Avg_Delivery_Time
from shipments
where DeliveryDate is not null;

-- Courier Performance
select Courier, count(*) as TotalDeliveries, sum(DeliveryStatus = 'Delivered') as Delivered
from shipments
group by Courier;

-- Product Ranking by Sale
select productName, TotalSales, rank()over(order by TotalSales desc) as RankNo
from (
select p.productName, sum(oi.TotalPrice) as TotalSales
from products p
join orderitems oi
on p.ProductID = oi.ProductID
group by p.productName)t;

-- 24. Customer Spending Ranking
select customerid, fullName, TotalSpendings, rank()over(order by TotalSpendings desc) as rankno
from (
select o.customerid, concat(c.firstName,c.lastName) as fullName, sum(o.OrderTotal) as TotalSpendings
from orders o
join customers c
on o.customerid = c.customerid
group by customerid)t;

-- 25. Running Monthly Revenue
select months, sum(Revenue) over(order by months) as RunningTotal
from (
select month(OrderDate) as months, sum(OrderTotal) as Revenue
from orders
group by months)t;

-- 26. Customer Lifetime Value
select o.customerid, concat(c.firstName,' ',c.lastName) as CustomerName,sum(o.Ordertotal) as TotalSpendings
from orders o
join customers c
on o.customerid = c.customerid
where orderstatus = 'Delivered'
group by customerid
order by TotalSpendings desc;

-- 27. Repeat Customers
select customerid, count(orderid) as TotalOrders
from orders
group by customerid
having count(orderid)>1;

-- 28. Low Stock Products
select p.ProductName, i.StockAvailable
from products p
join inventory i
on p.productid = i.productid
where i.StockAvailable < i.ReorderLevel;

-- 29. Product Profit Analysis
select productName, (sellingPrice-costPrice) as profit
from products
order by profit desc;

-- 30. Category Profitability
select c.CategoryName, sum((p.sellingPrice-p.costPrice)*oi.Quantity) as profit
from orderitems oi
join  products p 
on oi.productid = p.productid
join categories c
on p.categoryid = c.categoryid
group by c.CategoryName
order by profit desc;

-- 1. Customer Total Spending Using CTE
with customer_spendings as (
select concat(c.firstName,' ',c.lastName) as CustomerName, sum(o.OrderTotal) as TotalSpendings
from orders o
join 
customers c 
on o.customerid = c.customerid
where orderstatus = 'Delivered'
group by CustomerName
)
select * from customer_spendings;

-- MONTHLY SALES ANALYSIS USING CTE
with monthly_Sales as (
select month(orderdate) as months, sum(orderTotal) as TotalSales
from orders
where orderstatus = 'Delivered'
group by months
)
select * from monthly_Sales;

-- Create Sales Summary View
create view Sales_summary as 
select o.OrderID, o.OrderDate, concat(c.firstName,' ',c.lastName) as customerName, o.OrderTotal, o.OrderStatus
from customers c 
join orders o
on c.customerid = o.customerid;

select * from Sales_summary
where orderstatus = 'Returned';

-- Product Performance View
select * from products;
select * from orderitems;
create view Product_performance as
select p.productName, sum(oi.quantity) as units_Sold, sum(oi.UnitPrice) as Revenue
from orderitems oi
join products p
on oi.productID = p.productID
group by p.productName;

select * from Product_performance
order by Revenue desc;

-- Customer Order History Procedure
select * from orders;
DELIMITER //
create procedure Customerorders
(
in customerID int
)
begin
	select o.orderid, o.orderdate, o.orderstatus, o.orderTotal
	from orders o
	where o.customerid = customerID;
end //
DELIMITER ;

CALL Customerorders(1);

-- Product Sales Procedure
Delimiter //
create procedure ProductSales
(
in prodid int
)
begin
	select * from orderitems;
    select p.productName, sum(oi.TotalPRice) as Totalsales
    from products p
    join orderitems oi
    on p.productid = oi.productid
    where p.productid = prodid
    group by p.productName;
end //
delimiter ;

call ProductSales(3);

-- Inventory Update Trigger
delimiter //
create trigger ReduceStock
after insert on orderitems
for
each row
begin
	update inventory
    set stockavailable = stockavailable - new.quantity
    where productid = new.productid;
end //
delimiter ;

-- RFM CUSTOMER SEGMENTATION(Recency, frequency, monetary)

with RFM as 
(
select c.customerid,
concat(c.firstName,c.lastName) as customerName,
datediff(current_date,max(o.orderdate)) as Recency,
count(o.orderid) as frequency,
sum(o.orderTotal) as monetary
from customers c
join orders o
on c.customerid = o.customerid
group by c.customerid
)
select * from RFM
order by monetary desc;

-- High Value Customers
with customersegment as
(
select customerid,
sum(ordertotal) as Totalspend
from orders
where orderstatus = 'Delivered'
group by customerid
)
select * from customersegment
where Totalspend>100000;

-- Analyze customers based on registration month
SELECT
MONTH(c.RegistrationDate)
AS CohortMonth,
COUNT(DISTINCT c.CustomerID)
AS Customers,
SUM(o.OrderTotal)
AS Revenue
FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID
GROUP BY
MONTH(c.RegistrationDate);

-- Find products purchased together.
SELECT
a.ProductID AS Product1,
b.ProductID AS Product2,
COUNT(*) AS Frequency
FROM OrderItems a
JOIN OrderItems b
ON a.OrderID=b.OrderID
AND a.ProductID < b.ProductID
GROUP BY
a.ProductID,
b.ProductID
ORDER BY Frequency DESC;

-- BUSINESS KPIs
-- Total Sales
SELECT
SUM(OrderTotal) as TotalSales
FROM Orders
WHERE OrderStatus='Delivered';

-- Average Order Value
SELECT
AVG(OrderTotal) as AverageSales
FROM Orders;

-- Customer Count
SELECT
COUNT(DISTINCT CustomerID) Total_Customers
FROM Orders;

-- Return Rate
SELECT
(
SUM(OrderStatus='Returned')
/
COUNT(*)
)*100 AS ReturnRate
FROM Orders;

