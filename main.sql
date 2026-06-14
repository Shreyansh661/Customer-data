--CREATE TABLE Customers(
--    Customer_id int primary key,
--    name text,
--    country text,
--    grade int
--);

--CREATE TABLE Orders(
--    Order_id int PRIMARY KEY,
--    name text,
--    amount int,
--    cost real,
--    Customer_id text
--);
--
--INSERT INTO Customers
--VALUES  (1005,'Arnald','USA',265),
--        (1006,'Organo','Brazil',333),
--        (1007,'Hào Wang','China',424),
--        (1008,'Armin','Russia',254),
--        (1009,'Eran','Russia',542),
--        (1010,'Jones','USA',532);
--
--INSERT INTO Orders
--VALUES  (5007,'32 GB DDR 5 RAM',2,45000,1005),
--        (5008,'Intel i7 580V',1,40500,1005),
--        (5009,'Balisong',1,1500,1006),
--        (5010,'Sony Bravia OLED 65 inch',1,123490,1010),
--        (5011,'32 GB DDR 5 RAM',2,45000,1007),
--        (5012,'Heater',5,155000,1008),
--        (5013,'2508 carbon steel full tang katana',3,55000,1009),
--        (5014,'Nintendo Switch',1,30000,1010);
        

SELECT * from Customers
WHERE name LIKE 'a%';

SELECT * FROM Customers
WHERE name LIKE '%or%';

SELECT Customers.name as "Customer",Customers.country,Orders.name as "Order name",Orders.cost
from Customers
JOIN Orders on Customers.Customer_id = Orders.Customer_id;

SELECT Customers.country,Count(Customers.country) as "Number of orders"
from Customers
join Orders on Customers.Customer_id = Orders.Customer_id
GROUP by Customers.country;

