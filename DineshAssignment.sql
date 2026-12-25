-- Show customer number, customer name, state and credit limit from customers table for below conditions.
--  Sort the results by highest to lowest values of creditLimit.
-- State should not contain null values
-- credit limit should be between 50000 and 100000
select customerNumber,customerName,
state,creditlimit 
from customers
where state is not null and
creditlimit between 50000 and 100000
order by creditlimit desc;


-- Show the unique productline values containing the word cars at the end from products table.
select* from products;
select distinct productline from products
where productline like '%cars%';


-- 	Show the orderNumber, status and comments from orders table for shipped status only. 
-- If some comments are having null values then show them as “-“.
select *from orders;
select ordernumber,status,ifnull(comments,'-')as comments from orders
where status ='shipped';


-- Select employee number, first name, job title and job title abbreviation from employees table based on following conditions.
-- If job title is one among the below conditions, then job title abbreviation column should show below forms.
-- 	President then “P”
-- Sales Manager / Sale Manager then “SM”
-- Sales Rep then “SR”
-- Containing VP word then “VP” 
select * from employees;
select employeenumber,firstname,jobtitle,case 
when jobtitle='president' then 'P'
when jobtitle='sales Manager' then 'SM'
when jobtitle='sales rep' then 'SR'
When jobtitle like '%vp%' then'vp'
else 'SM'
end as job_titles from employees;

-- For every year, find the minimum amount value from payments table.alter
select* from payments;
select year(paymentdate)as every_year,min(amount) as minimum_amount from payments
group by year(paymentdate);

-- For every year and every quarter, find the unique customers and total orders from orders table.
--  Make sure to show the quarter as Q1,Q2 etc
select * from orders;
select distinct customerNumber,count(*) as total_orders,
quarter(orderdate) as quarterly,
year(orderdate) as year from orders
group by customernumber,quarter(orderdate),year(orderdate);


-- Create a journey table with following fields and constraints.
-- Bus_ID (No null values)
-- Bus_Name (No null values)
-- Source_Station (No null values)
-- Destination (No null values)
-- Email (must not contain any duplicates)
create database verso;
create table journey (Bus_ID int primary key,
Bus_Name varchar(100) not null,
Source_Station varchar(100) not null ,
Destination varchar(100)not null,
Email varchar(100) not null);
describe journey;


-- Create vendor table with following fields and constraints.
-- Vendor_ID (Should not contain any duplicates and should not be null)
-- Name (No null values)
-- Email (must not contain any duplicates)
-- Country (If no data is available then it should be shown as “N/A”)
create table vendor(Vendor_ID int primary key,
vendor_name varchar(100) not null,
Email varchar(100) not null,
Country varchar(100) not null default 'N/A');
drop table vendor;
describe vendor;

-- Create movies table with following fields and constraints.
-- Movie_ID (Should not contain any duplicates and should not be null)
-- Name (No null values)
-- Release_Year (If no data is available then it should be shown as “-”)
-- Cast (No null values)
-- Gender (Either Male/Female)
-- No_of_shows (Must be a positive number)
create table movie(Movie_ID int unique not null,
Name varchar(50) not null,
Release_Year char(4) not null default '-',
Cast varchar(100) not null,
Gender char(1) not null,
No_of_shows int not null);
 describe movie;

-- Create the following tables. Use auto increment wherever applicable
-- 	Suppliers
--  supplier_id - primary key
--  supplier_name
--  location
create table suppliers(s_id int primary key auto_increment ,
s_name varchar(100) not null,
location varchar(100) not null);

-- Product
-- product_id - primary key
--  product_name - cannot be null and only unique values are allowed
--  description
--  supplier_id - foreign key of supplier table
create table product(product_id int primary key auto_increment,
product_name varchar(100) not null,
description varchar(100) not null,
s_id int not null,
foreign key(s_id) references suppliers(s_id));

-- Stock
--  id - primary key
--  product_id - foreign key of product table
--  balance_stock
create table stock(id int primary key,
balance_stock int not null,
product_id int not null,
foreign key(product_id) references product(product_id));

describe stock;

-- Show employee number, Sales Person (combination of first and last names of employees),
--  unique customers for each employee number and sort the data by highest to lowest unique customers.
-- Tables: Employees, Customers
select* from employees;
select*from customers;

select distinct c.salesrepemployeenumber,
concat(e.firstname, e.lastname) as sales_person,
e.employeenumber from employees e
inner join customers c on e.employeenumber=c.salesRepEmployeeNumber
order by e.employeenumber desc;

-- Show total quantities, total quantities in stock, left over quantities for each product and each customer. Sort the data by customer number.
-- Tables: Customers, Orders, Orderdetails, Products

select c.customernumber,c.customername
,p.productcode,p.productname,
sum(s.quantityordered) as total_quantity,
p.quantityinstock as qty_in_stock,
p.quantityinstock-sum(s.quantityordered) as left_over_qty
from customers c
join orders f on c.customernumber=f.customernumber
join orderdetails s on f.ordernumber=s.ordernumber
join products p on s.productcode=p.productcode
where status='shipped'
group by c.customernumber,c.customername,
p.productcode,p.productname,
p.quantityinstock
order by c.customernumber asc;

-- Create below tables and fields. (You can add the data as per your wish)
--	Laptop: (Laptop_Name)
--	Colours: (Colour_Name)
-- Perform cross join between the two tables and find number of rows.

use verso;
create table laptop(id int,laptop_name varchar(100));

insert into laptop values(101,'HP'),
(102,'DELL'),(103,'ACER'),(104,'INTEL'),(105,'LENOVO');
Describe laptop;
select * from laptop;

create table colours(id int,colour_name varchar(100));
insert into colours values(101,'green'),(102,'red'),
(103,'yellow'),(104,'orange'),(105,'pink');
select * from colours;

select count(*) 
from ( select l.id,l.laptop_name,c.colour_name
 from laptop l cross join colours c ) as no_of_rows;

-- Create table project with below fields.
--	EmployeeID
--	FullName
--	Gender
--	ManagerID
-- Add below data into it.

use verso;
create table project1(emp_id int primary key,fullname varchar(100),Gender char(1),manager_id int);
drop table project1;
INSERT INTO Project1 VALUES(1, 'Pranaya', 'M', 3),
(2, 'Priyanka', 'F', 1),(3, 'Preety', 'F', NULL),(4, 'Anurag', 'M', 1),(5, 'Sambit', 'M', 1),(6, 'Rajesh', 'M', 3),
(7, 'Hina', 'F', 3);

select e.fullname,d.fullname from 
project1 e join project1 d on e.manager_id=d.emp_id;

-- Create table facility. Add the below fields into it.
--	Facility_ID
--	Name
--	State
--	Country
-- Alter the table by adding the primary key and auto increment to Facility_ID column.
-- Add a new column city after name with data type as varchar which should not accept any null values.
create table facility(facility_id int,name varchar(100),state varchar(100),country varchar(100));
alter table facility modify facility_id int primary key auto_increment;
describe facility;
alter table facility add column city varchar(100) after name;

-- Create table university with below fields.
-- ID
-- Name
-- Add the below data into it as it is. INSERT INTO University
create table university(Id INT,NAME VARCHAR(100));
INSERT INTO University
VALUES (1, "  Pune   University  "), (2, " Mumbai   University  "), (3, "  Delhi University  "),
(4, "Madras University"),
(5, "Nagpur University");

select id,concat(substr(trim(name),1,instr(trim(name),' ')-1),' ',right(trim(name),10)) as university_name from university;

-- Create the view products status. 
-- Show year wise total products sold.
--  Also find the percentage of total value for each year. 
 use classicmodels;
select*from products;
select*from orders;
select*from orderdetails;

create view product_status as select year(o.shippeddate) as year_wise, 
sum(s.quantityordered)as total_orders, round(sum(s.quantityordered)/
															 (select sum(s1.quantityordered)
															   from orders o1
															inner join orderdetails s1 on o1.ordernumber=s1.ordernumber
															where o1.status='shipped')*100,2) as percentage
from orders o
inner join orderdetails s on o.ordernumber=s.ordernumber
inner join products p on s.productcode=p.productcode
where o.status='shipped'
group by year(o.shippeddate);

select*from product_status;
select*from product_status;

-- Create a stored procedure GetCustomerLevel which takes input as customer number and gives the output as either Platinum,
--  Gold or Silver as per below criteria.

select*from orders;
use classicmodels;
select*from customers;

delimiter //
create procedure Get_customer_level( in customerid int,inout out_status varchar(100))
begin
select 
case 
when creditlimit < 25000 then 'Silver'
when creditlimit between 25000 and 100000 then 'Gold'
else 'platinum'
end into out_status from customers where customernumber=customerid;
end//
delimiter ;

 call get_customer_level(103,@status);
select @status;

select*from customers;
select*from payments;

-- 2)	Create a stored procedure Get_country_payments which takes in year and country as inputs and gives year wise, 
-- country wise total amount as an output. Format the total amount to nearest thousand unit (K)
-- Tables: Customers, Payments

delimiter //
create procedure Get_country_payments( in year int,
in country varchar(100),out total_amount varchar(100))
begin
declare overall decimal(10,0);
select sum(p.amount) into overall
from customers c
join payments p on c.customernumber=p.customernumber
where year(p.paymentdate)=year and  c.country=country;
set total_amount=concat(round(overall/1000,0),'k');
end//
delimiter ;

call get_country_payments(2003,'usa',@total_amount);
select @total_amount;

-- Calculate year wise, month name wise count of orders and year over year (YoY) percentage change. Format the YoY values in no decimals and show in % sign.
-- Table: Orders
with order_sum as(select year(orderdate) as year_wise,monthname(orderdate)as month_name,
month(orderdate)as month_no,count(*) as total_orders
from orders 
group by year(orderdate),month(orderdate), monthname(orderdate)
),
with_lag as( select year_wise, month_no,
month_name,total_orders,
lag(total_orders) over (partition by  month_no order by year_wise) as last_year_count 
from order_sum)
select year_wise,month_name,total_orders,
concat(round((total_orders-last_year_count)*100/last_year_count,0) ,'%')as YOY
from with_lag
order by year_wise,month_no;

-- Create the table emp_udf with below fields.
-- Emp_ID
-- Name
-- DOB
-- Add the data as shown in below query. 
-- Create a user defined function calculate_age which returns the age in years and months (e.g. 30 years 5 months) by accepting DOB column as a parameter.
use verso;
create table emp_udf(emp_id int primary key auto_increment ,name varchar(100),DOB date );

INSERT INTO Emp_UDF(Name, DOB)
VALUES ("Piyush", "1990-03-30"), ("Aman", "1992-08-15"), ("Meena", "1998-07-28"),
("Ketan", "2000-11-21"), ("Sanjay", "1995-05-21");
 select*from emp_udf;

 
delimiter //
create function age_value(Datee date)
returns varchar(100) deterministic

 begin 
 declare years int ;
 declare months int;
 declare output varchar(50);
 
 set years = year(curdate())- year(datee);
 set months= month(curdate())-month(datee);
 
 if months<0 then
 set years = years-1 ;
 set months = months + 12;
 end if ;
 set output = concat(years,'years',MONTHS,'Months');
 return output;

end //
delimiter ;

select age_value('2002-09-23')as Age_wise;


-- Display the customer numbers and customer names from customers table who have not placed any orders using subquery
-- Table: Customers, Orders
select*from customers;
select*from orders;

select distinct customernumber,customername from customers
where customernumber not in (select customernumber from orders);
 
 -- Write a full outer join between customers and orders
 -- using union and get the customer number, customer name, count of orders for every customer.

select c.customernumber,c.customername,count(*) as no_of_orders from customers c
left join orders o on c.customernumber=o.customernumber
group by c.customernumber,c.customername
union
select c.customernumber,c.customername,count(*) as no_of_orders from customers c
right join orders o on c.customernumber=o.customernumber
group by c.customernumber,c.customername;


-- Show the second highest quantity ordered value for each order number. Table: Orderdetails
use classicmodels;
select ordernumber,max(quantityordered) as second_high_qty_ordered from
(select ordernumber,quantityordered,
dense_rank()over(partition by ordernumber order by quantityordered desc) 
as rnk from orderdetails) as ranked
where rnk=2
group by ordernumber
order by ordernumber desc;

-- For each order number count the number of products and then find the min and max of the values among count of orders.
-- Table: Orderdetails
(SELECT orderNumber, COUNT(productCode) AS product_count, 'MAX' AS type
FROM Orderdetails
GROUP BY orderNumber
ORDER BY product_count DESC
LIMIT 1)

UNION ALL

(SELECT orderNumber, COUNT(productCode) AS product_count, 'MIN' AS type
FROM Orderdetails
GROUP BY orderNumber
ORDER BY product_count ASC
LIMIT 1);


-- Find out how many product lines are there for which the buy price value is greater than the average of buy price value. 
-- Show the output as product line and its count.
SELECT productLine,COUNT(*) AS count
FROM products
WHERE buyPrice > (SELECT AVG(buyPrice) FROM products)
GROUP BY productLine
ORDER BY count DESC;

-- Create the table Emp_EH. Below are its fields.
-- EmpID (Primary Key)
-- EmpName
-- EmailAddress
-- Create a procedure to accept the values for the columns in Emp_EH. 
-- Handle the error using exception handling concept. Show the message as “Error occurred” in case of anything wrong.

create table emp_eh(empid int primary key,empname varchar(100),emailaddress varchar(100));
DELIMITER //
CREATE PROCEDURE Emp_EH(
    IN p_EmpID INT,
    IN p_EmpName VARCHAR(100),
    IN p_EmailAddress VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error occurred' AS Message;
    END;

    INSERT INTO Emp_eh (empid, empname, emailaddress)
    VALUES (p_EmpID, p_EmpName, p_EmailAddress);
    
    SELECT 'Record Inserted Successfully' AS Message;
END //
DELIMITER ;

call emp_eh(101,'surjan','surjan@example.com');

-- Create the table Emp_BIT. Add below fields in it.
-- Name
-- Occupation
-- Working_date
-- Working_hours;
use  verso;
create table emp_bit (name varchar(100),occupation varchar(50),working_date date,working_hrs int );
 INSERT INTO emp_bit VALUES
('Robin', 'Scientist', '2020-10-04', 12),
('Warner', 'Engineer', '2020-10-04', 10),
('Peter', 'Actor', '2020-10-04', 13),
('Marco', 'Doctor', '2020-10-04', 14),
('Brayden', 'Teacher', '2020-10-04', 12),
('Antonio', 'Business', '2020-10-04', 11);
-- Create before insert trigger to make sure any new value of Working_hours,
--  if it is negative, then it should be inserted as positive.

delimiter //
create trigger trg_emp_bit  
before insert
on emp_bit for each row
begin
if new.working_hrs<0 then
 set new.working_hrs=abs(new.working_hrs);
end if;
end //
delimiter ;
drop trigger if exists trg_emp_bit;
insert into emp_bit values('vihan','trainee','2020-05-14','-2');
select*from emp_bit;







 





