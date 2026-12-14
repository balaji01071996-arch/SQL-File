Create Database Projects;
Use Projects;
set sql_safe_updates = 0;

-- 1
Create table Employees(
Emp_id INT,Emp_Name Varchar(50),Dept Varchar(10),Salary INT);
Insert into Employees(Emp_id, Emp_Name, Dept, Salary)
Values (101, 'Ravi', 'IT', 60000),(102, 'Priya', 'HR', 45000),
(103, 'Arun', 'IT', 75000),(104, 'Meena', 'Finance', 55000),(105, 'Karthik', 'IT', 70000);
select * from Employees;

-- 3
Create table Projects.Customers(Cust_id INT,Cust_Name Varchar(20));
Insert into Projects.Customers(Cust_id, Cust_Name)
Values (1, 'Ravi'),(2, 'Priya'),(3, 'Arun'),(4, 'Meena');

Create table Projects.orders(order_id INT,Cust_id INT,Amount int);
Insert into Projects.orders(order_id, Cust_id, Amount)
Values (101, 1, 5000),(102,2, 7000),(103,1, 3000);
select * from orders;
select * from customers;

-- 4
Create table Projects.Employees1(emp_id INT,emp_name varchar(20),department varchar(10),salary int);
Insert into Projects.employees1(emp_id, emp_name,department, Salary)
Values (101,'Ravi','IT', 60000),(102,'Priya','HR',45000),(103,'Arun','IT',75000),
(104,'Meena','Finance',55000),(105,'Karthik','IT',70000),(106,'Divya','HR',65000);
select * from employees1;

-- 5 

Create table Projects.orders1(order_id INT,order_date date,customer_id INT,amount int);
Insert into Projects.orders1(order_id, order_date,customer_id, amount)
Values (101,'2026-01-10',1,5000),(102,'2026-01-15',2,7000),(103,'2026-02-05',1,4000),
(104,'2026-02-20',3,8000),(105,'2026-03-10',2,6000);
select * from Projects.orders1;

-- 11 
create table Projects.Customers1(Cust_id INT,Cust_Name Varchar(20),Email_id Varchar(20));
Insert into Projects.Customers1(Cust_id,Cust_name,Email_id)
Values (101,'Ravi','ravi@gmail.com'),(102,'Priya','Prya@gmail.com'),
(103,'Arun','ravi@gmail.com'),(104,'Meena','Meena@gmail.com');
select * from Projects.Customers1;

-- 12 Employees Joined in the Same Year 

Alter table Projects.employees1
add column Joining_date Date;

UPDATE Projects.employees1
SET joining_date = '2024-06-12'
where emp_id = 106;
select * from employees1;

-- 13 Products Never Sold 

create table projects.products(prod_id INT,prod_name Varchar(15),price int);
insert into projects.products(prod_id, prod_name,price)
values(1,"laptop",60000),(2,"Mouse",1000),(3,"Keyboard",2000),(4,"Monitor",15000);

create table projects.sales(sales_id Int,prod_id int,quantity int);
insert into projects.sales(sales_id, prod_id, quantity)
values (101,1,2),(102,2,5),(103,1,1);
select * from products;
select * from Sales;

-- 14 Calculate Product Revenue

create table projects.products1(prod_id INT,prod_name Varchar(15),price int);
insert into projects.products1(prod_id, prod_name,price)
values(1,"laptop",60000),(2,"Mouse",1000),(3,"Keyboard",2000);
create table projects.sales0(sales_id Int,prod_id int,quantity int);
insert into projects.sales0(sales_id, prod_id, quantity)
values (101,1,2),(102,2,5),(103,1,1),(104,3,4);

-- 15 Employee and Manager Details 

Create table projects.Employees2(Emp_id INT,Emp_Name Varchar(50),Manager_id INT);
Insert into projects.Employees2(Emp_id, Emp_Name, manager_id)
Values (101, 'Ravi',Null),(102, 'Priya',101),(103, 'Arun',101),(104, 'Meena',102),(105, 'Karthik',102);
select * from projects.Employees2;

-- 16 Find Employees Without Managers 

Create table projects.Employees2_1(Emp_id INT,Emp_Name Varchar(50),Manager_id INT);
Insert into projects.Employees2_1(Emp_id, Emp_Name, manager_id)
Values (101, 'Ravi',Null),(102, 'Priya',101),(103, 'Arun',101),(104, 'Meena',102),(105, 'Karthik',Null);
select * from projects.Employees2_1;

-- 18 Find Missing Employee IDs

Create table projects.Employees3(Emp_id INT,Emp_Name Varchar(50));
Insert into projects.Employees3(Emp_id, Emp_Name)
Values (101, 'Ravi'),(102, 'Priya'),(104, 'Arun'),(105, 'Meena');
select * from projects.Employees3;

-- 19 Find Employees With Same Salary 

Create table projects.Employees4(Emp_id INT,Emp_Name Varchar(50),salary int);
Insert into projects.Employees4(Emp_id, Emp_Name, Salary)
Values (101, 'Ravi',50000),(102,'Priya',60000),(103,'Arun',50000),
(104,'Meena',70000),(105,'Karthik',60000);
select * from projects.Employees4;

-- 21 Running Total of Sales

create table projects.sales1(sale_id int,sale_date date,amount int);
insert into projects.sales1(sale_id, sale_date, amount)
values (101, '2026-01-01',5000),(102, '2026-01-05',3000),(103, '2026-01-10',7000),(104, '2026-01-15',4000);
select * from projects.sales1;

-- 22 Compare Current Sale With Previous Sale 

create table projects.sales1_1(sale_id int,sale_date date,amount int);
insert into projects.sales1_1(sale_id, sale_date, amount)
values (101, '2026-01-01',5000),(102, '2026-01-02',7000),(103, '2026-01-03',6000),(104, '2026-01-04',9000);
select * from projects.sales1_1;

-- 23 Calculate Month-over-Month Sales Difference

create table projects.sales2(monthh varchar(15),total_sales int);
insert into projects.sales2(monthh, total_sales)
values ("january", 50000),("February", 65000),("March", 60000),("April", 80000);
select * from projects.sales2;

-- 24 Find First Order of Each Customer 

Create table Projects.orders2(order_id INT,order_date date,customer_id INT,amount int);
Insert into Projects.orders2(order_id, order_date,customer_id, amount)
Values (101,'2026-01-10',1,5000),(102,'2026-02-15',1,7000),
(104,'2026-01-20',2,3000),(105,'2026-03-10',2,6000);
select * from Projects.orders2;

-- 26 Customers With Multiple Orders 

create table Projects.orders3(order_id INT,customer_id INT,amount int);
Insert into Projects.orders3(order_id, customer_id, amount)
Values (101,1,5000),(102,1,7000),(103,2,3000),(104,3,6000),(105,3,4000);
select * from Projects.orders3;

-- 27 Find the Third Highest Distinct Salary

Create table Projects.Employees5(Emp_id INT,Emp_Name Varchar(50),Salary INT);
Insert into Projects.Employees5(Emp_id, Emp_Name, Salary)
Values (101, 'Ravi',90000),(102, 'Priya',70000),(103, 'Arun',90000),
(104, 'Meena',60000),(105, 'Karthik',80000);
select * from Projects.Employees5;
drop table Employees5;
-- 28 Find Products Above Average Price 

create table projects.products2(prod_id INT,prod_name Varchar(15),price int);
insert into projects.products2(prod_id, prod_name,price)
values(1,"laptop",60000),(2,"Mouse",1000),(3,"Keyboard",15000),(4,"Monitor",3000);
select * from Projects.products2;

-- 29 Find the Most Expensive Product in Each Category

create table projects.products3(prod_id INT,prod_name Varchar(15),category Varchar(15),price int);
insert into projects.products3(prod_id, prod_name,category,price)
values(1,"laptop","Electronics",60000),(2,"Mouse","Electronics",1000),(3,"Chair","Furniture",8000),
(4,"Table","Furniture",15000),(5,"Monitor","Electronics",20000);
select * from Projects.products3;

-- 30  Find Departments With More Than 3 Employees

Create table Employees6(Emp_id INT,Emp_Name Varchar(50),Dept Varchar(10));
Insert into Employees6(Emp_id, Emp_Name, Dept)
Values (101, 'Ravi', 'IT'),(102, 'Priya', 'IT'),(103, 'Arun', 'IT'),
(104, 'Meena', 'HR'),(105, 'Karthik', 'IT'),(106, 'Divya', 'IT'),(107, 'Sanjay', 'Finance');
select * from Projects.employees6;

-- 31 Employees Above Their Manager's Salary

Create table Employees7(Emp_id INT,Emp_Name Varchar(50),Salary INT,mngr_id Varchar(50));
Insert into Employees7(Emp_id, Emp_Name, Salary, mngr_id)
Values (101, 'Ravi', 60000, null),(102, 'Priya', 70000, 101),(103, 'Arun', 50000, 101),
(104, 'Meena', 80000, 102),(105, 'Karthik', 65000, 102);
select * from Projects.employees7;

-- 32 Department Salary Difference

select * from Projects.employees1;

-- 33 Customers Who Purchased Every Product

create table Projects.customers2(cust_id int,cust_name varchar(20));
insert into Projects.customers2(cust_id,cust_name)
Values(1,"Ravi"),(2,"Priya"),(3,"Arun");
create table Projects.products4(prod_id int,prod_name varchar(20));
insert into Projects.products4(prod_id,prod_name)
Values(101,"Laptop"),(102,"Mouse"),(103,"Keyboard");
create table Projects.Sales3(cust_id int,prod_id int);
insert into Projects.sales3(cust_id,prod_id)
Values(1,101),(1,102),(1,103),(2,101),(2,102),(3,101);
select * from customers2;
select * from Projects.products4;
select * from Projects.sales3;

-- 34 Find the Longest Employee Tenure

select * from employees8;

-- 35. Orders With Above-Average Order Amount

Create table orders4(order_id INT,cust_id INT,amount int);
Insert into orders4(order_id, cust_id, amount)
Values (101, 1, 5000),(102, 2, 12000),(103, 3, 7000),(104, 1, 15000),(105, 4, 4000);
select * from orders4;

-- 36 Category With the Most Products

Create table products5(Prod_id INT,Prod_Name Varchar(50),Category Varchar(50));
Insert into products5(Prod_id, Prod_Name, Category)
Values (101, 'Laptop',"Elec"),(102, 'Mouse',"Elec"),(103, 'Keyboard',"Elec"),(104, 'Chair',"Furni"),
(105, 'Table',"Furni"),(106, 'Pen',"Stationery");
select * from products5;

-- 37 Employees With No Salary Change

CREATE TABLE employees10 (emp_id INT,salary_date DATE,salary DECIMAL(10,2));
INSERT INTO employees10 (emp_id, salary_date, salary)
VALUES(101, '2025-01-01', 50000),(101, '2025-06-01', 50000), (102, '2025-01-01', 60000),
(102, '2025-06-01', 70000), (103, '2025-01-01', 55000),(103, '2025-06-01', 55000);

-- 38 Detect Consecutive Login Days 

CREATE TABLE user_logins (user_id INT, login_date DATE);
INSERT INTO user_logins (user_id, login_date)
VALUES(101, '2026-01-01'), (101, '2026-01-02'),(101, '2026-01-03'), 
(102, '2026-01-01'), (102, '2026-01-03'),(103, '2026-01-05'), (103, '2026-01-06');

-- 39 Find the Second Order of Each Customer

CREATE TABLE orders5 (order_id INT PRIMARY KEY, customer_id INT,order_date DATE, amount DECIMAL(10,2));
INSERT INTO orders5 (order_id, customer_id, order_date, amount)
VALUES(101, 1, '2026-01-01', 5000), (102, 1, '2026-02-10', 7000), (103, 1, '2026-03-15', 3000),
(104, 2, '2026-01-05', 6000), (105, 2, '2026-02-20', 9000);

-- 40 Calculate Percentage Contribution of Each Department 

CREATE TABLE employees11 (
emp_id INT PRIMARY KEY, emp_name VARCHAR(50),department VARCHAR(50),salary DECIMAL(10,2));
INSERT INTO employees11 (emp_id, emp_name, department, salary)
VALUES(101, 'Ravi', 'IT', 60000),(102, 'Priya', 'IT', 80000),
(103, 'Arun', 'HR', 50000),(104, 'Meena', 'HR', 70000),(105, 'Karthik', 'Finance', 40000);

-- 41 Department Hierarchy — Recursive CTE

CREATE TABLE employees12 (emp_id INT PRIMARY KEY,emp_name VARCHAR(50),manager_id INT NULL);
INSERT INTO employees12 (emp_id, emp_name, manager_id)
VALUES(101, 'Ravi', NULL),(102, 'Priya', 101),(103, 'Arun', 101),
(104, 'Meena', 102),(105, 'Karthik', 104),(106, 'Divya', 103);

-- 42 Find Employees Whose Salary Increased Continuously

CREATE TABLE salary_history (emp_id INT,salary_date DATE,salary DECIMAL(10,2));
INSERT INTO salary_history (emp_id, salary_date, salary)
VALUES(101, '2025-01-01', 50000),(101, '2025-06-01', 55000),(101, '2026-01-01', 60000),
(102, '2025-01-01', 60000),(102, '2025-06-01', 65000),(102, '2026-01-01', 62000);

-- 43 Top 3 Customers by Revenue in Each Year

CREATE TABLE orders6 (order_id INT PRIMARY KEY,customer_id INT,order_date DATE,amount DECIMAL(10,2));
INSERT INTO orders6 (order_id, customer_id, order_date, amount)
VALUES(101, 1, '2025-01-10', 5000),(102, 2, '2025-02-15', 8000),(103, 1, '2025-03-10', 7000),
(104, 3, '2025-04-20', 10000),(105, 2, '2026-01-15', 12000),(106, 1, '2026-02-10', 15000);

-- 44 Find Missing Dates in Daily Sales 

CREATE TABLE daily_sales (sale_date DATE,total_sales DECIMAL(10,2));
INSERT INTO daily_sales (sale_date, total_sales)
VALUES('2026-01-01', 5000),('2026-01-02', 7000),
('2026-01-04', 6000),('2026-01-06', 9000);

-- 45 Find the Longest Consecutive Login Streak

CREATE TABLE user_logins1 (user_id INT,login_date DATE);
INSERT INTO user_logins1 (user_id, login_date)
VALUES(101, '2026-01-01'),(101, '2026-01-02'),(101, '2026-01-03'),
(101, '2026-01-06'),(102, '2026-01-01'),(102, '2026-01-02'),(102, '2026-01-05');

-- 46 Customers Who Bought the Same Products 

CREATE TABLE sales4 (customer_id INT,product_id INT);
INSERT INTO sales4 (customer_id, product_id)
VALUES(101, 1),(101, 2),(101, 3),(102, 1),(102, 2),(102, 3),(103, 1),(103, 2);

-- 47 Running Percentage of Total Sales

CREATE TABLE sales5 (sale_date DATE,amount DECIMAL(10,2));
INSERT INTO sales5 (sale_date, amount)
VALUES('2026-01-01', 5000),('2026-01-02', 10000),('2026-01-03', 15000),('2026-01-04', 20000);

-- 48 Find Customers With Increasing Monthly Spending 

CREATE TABLE customer_monthly_sales (customer_id INT,monthh VARCHAR(20),amount DECIMAL(10,2));
INSERT INTO customer_monthly_sales (customer_id, monthh, amount)
VALUES(101, 'January', 5000),(101, 'February', 7000),(101, 'March', 9000),
(102, 'January', 8000),(102, 'February', 6000),(102, 'March', 10000);

-- 49 Find the Median Salary

CREATE TABLE employees13 (emp_id INT PRIMARY KEY,emp_name VARCHAR(50),salary DECIMAL(10,2));
INSERT INTO employees13 (emp_id, emp_name, salary)
VALUES(101, 'Ravi', 40000),(102, 'Priya', 50000),(103, 'Arun', 60000),
(104, 'Meena', 70000),(105, 'Karthik', 80000);

-- 50  Identify Customers With a Complete Purchase Sequence

CREATE TABLE orders7 (order_id INT PRIMARY KEY,customer_id INT,order_date DATE);
INSERT INTO orders7 (order_id, customer_id, order_date)
VALUES(1, 101, '2026-01-01'),(2, 101, '2026-01-10'),(3, 101, '2026-01-20'),
(4, 102, '2026-01-05'),(5, 102, '2026-01-25'),(6, 103, '2026-01-01');
create table Projects.customers3(cust_id int,cust_name varchar(20));
insert into Projects.customers3(cust_id,cust_name)
Values(101,"Ravi"),(102,"Priya"),(103,"Arun");
select * from customers3;
select * from orders7;