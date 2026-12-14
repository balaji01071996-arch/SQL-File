-- 1 - Employee Salary — Second Highest Salary 
-- without using subquery or Dense Rank
Select distinct salary from employees order by salary desc limit 1 offset 1;

-- Using sub Query
Select max(salary) from Employees where Salary < (select max(salary) as MX from Employees);

-- Using Dense Rank
Select Emp_Name, Salary from (Select *, Dense_Rank()over(order by Salary Desc) as Rnk 
from employees) as t where Rnk = 2;

-- 2  Department Average Salary 

Select Dept, avg(salary) as Avger from projects.Employees group by dept;

-- 3 Customers With No Orders 

select C.* from customers c left join orders O On c.cust_id = o.cust_id where o.cust_id IS NUll;

-- 4 Highest Salary in Each Department 

select emp_name, department, salary from employees1 e where salary = (select max(salary) as m 
from employees1 where department = e.department);
select emp_name, Department, salary from (select emp_name,department,salary, 
dense_rank()over(partition by department order by salary desc) as rnk from employees1)t where rnk =1;

-- 5 Employees Earning More Than Department Average

select emp_name, Department, Salary from employees1 where salary > 
(select avg(salary) as s from employees1 e where e.department = department);
select emp_name, department, salary from (select emp_name, Department, Salary, 
avg(salary) over(partition by department) as avg_slry from employees1)t where salary > avg_slry;

-- 6 Top 2 Highest Paid Employees Per Department 

select emp_name, Department, salary, rnk from (select emp_name,department,salary, 
dense_rank()over(partition by department order by salary desc) as rnk from employees1)t where rnk =2;

-- 7 Monthly Sales Analysis

select month(order_date) as Mnth, sum(amount) from orders1 group by mnth;

-- 8 Customers With Above-Average Total Orders
select * from customers;
select * from orders;
select C.Cust_id,C.Cust_Name, sum(o.amount) as Total, avg(o.amount) as avgamnt from orders o 
join customers c on C.Cust_id = O.Cust_id group by cust_id, Cust_Name
Having Total > avgamnt;

with temp as (select C.Cust_id,C.Cust_Name, sum(o.amount) as Total, avg(o.amount) as avgamnt from orders o 
join customers c on C.Cust_id = O.Cust_id group by cust_id, Cust_Name)
select Cust_id,Cust_Name, Total, avgamnt from temp where Total > avgamnt;

-- 9 Find Consecutive Employee Salaries 

Select * from employees1 order by salary desc;
select e.emp_id, e.emp_name, e.salary, lag(e.salary)over(order by e.salary) as previoussalary
from employees1 e ;

-- 10 Department With Maximum Total Salary 

select * from employees1;
select department, salary, rnk from(Select department, sum(salary) as salary,
 dense_rank()over(order by salary) as rnk 
from employees1 group by department)t where rnk =1;

-- 11 Duplicate Customer Records

select * from customers;
Select Email_id,Count(*) from Projects.Customers1 group by Email_id having Count(*) >1;
with temp1 as(Select email_id,Count(*) as cnt from Projects.Customers1 group by email_id)
select email_id, cnt from temp1 where cnt>1;

-- 12 Employees Joined in the Same Year 

select year(joining_date) as Yr, count(*) as cnt from projects.employees1 group by yr;

-- 13 Products Never Sold 

select * from products;
select * from  sales;
select  p.prod_id, p.prod_name from products p 
left join sales s on p.prod_id = s.prod_id where s.prod_id is null;

-- 14 Calculate Product Revenue
select * from products1;
select * from  sales0;

select p.prod_name,sum(s.quantity) as ttl_qty,sum(p.price * s.quantity) as revenue from products1 p 
join sales0 s on p.prod_id = s.prod_id group by p.prod_name,p.price;

-- 15 Employee and Manager Details 

select * from employees2;

select e.emp_name,m.emp_name from employees2 e left join employees m on e.manager_id = m.emp_id;

-- 16 Find Employees Without Managers 

select * from employees2_1;
select emp_id,emp_name from employees2_1 where manager_id is null;

-- 17 Count Employees Reporting to Each Manager 

select * from employees2;
select manager_id,count(manager_id) from employees2 group by manager_id;

-- 18 Find Missing Employee IDs 

select * from employees3;
with emp as (SELECT emp_id,LEAD(emp_id) OVER (ORDER BY emp_id) AS next_id FROM employees3)
select emp_id + 1 as missing_id from emp where next_id - emp_id >1;

-- 19 Find Employees With Same Salary 

select * from employees4;
select salary, count(*) from employees4 group by salary having count(*)>1;

-- 20 Find Employees With Unique Salaries

select * from employees4;
select emp_id,emp_name,salary from employees4 where salary = 
(select salary from employees4 group by salary having count(salary)<=1);
select emp_id,emp_name,salary from(select emp_id,emp_name,salary,count(*)
over(partition by salary) as rnk from employees4) t where rnk =1 ;

-- 21 Running Total of Sales 

select * from sales1;
select sale_date, amount, sum(amount)over(order by sale_date) as running_total from sales1;

-- 22 Compare Current Sale With Previous Sale 

select * from sales1_1;
select sale_date,amount,lag(amount)over(order by sale_date) as prev_sales from sales1_1;

-- 23 Calculate Month-over-Month Sales Difference

select * from projects.sales2;
select monthh, total_sales, lag(total_sales)over(order by str_to_date(monthh, "%M")) as lg, 
total_sales - lag(total_sales)over(order by str_to_date(monthh, "%M")) as blns from projects.sales2;

-- 24 Find First Order of Each Customer

select * from orders2;
select order_id,order_date,customer_id,amount from orders2 o 
where order_date = (select min(order_date) as min_date from orders2 where customer_id = o.customer_id);

-- 25 Find Latest Order of Each Customer

select * from orders2;
select order_id,order_date,customer_id,amount from orders2 o 
where order_date = (select max(order_date) as min_date from orders2 where customer_id = o.customer_id);

-- 26 Customers With Multiple Orders 

select * from orders3;
select customer_id, count(*) from orders3 group by customer_id having count(*) >1;

-- 27 Find the Third Highest Distinct Salary

select * from Employees5;
select emp_id, emp_name,salary from employees5 where salary = (select max(salary) as 3rd 
from Employees5 where salary < (select max(salary) as 2nd 
from Employees5 where salary < (select max(salary) as 1st from Employees5)));
select emp_id, emp_name,salary rnk from (select Emp_id, emp_name,salary, dense_rank()
over(order by salary desc) rnkfrom employees5)t where rnk = 3;
 
 -- 28 Find Products Above Average Price
 
 select * from products2;
 select Prod_id, prod_name, price from products2 where price > (select avg(price) from products2);
 
 -- 29 Find the Most Expensive Product in Each Category 
 
 select * from products3;
 select prod_name, category, price from products3 p where price = 
 (select max(price) as expense from products3 where category = p.category);
 
 -- 30  Find Departments With More Than 3 Employees
 
 select * from employees6;
 select dept, count(*) as cnt from employees6 group by dept having count(*) >= 3;
 
 -- 31 Employees Above Their Manager's Salary
 
 select * from employees7;
 select e.emp_id,e.emp_name,e.salary,m.emp_name,m.salary from employees7 e left join employees7 m on e.mngr_id = m.emp_id where e.salary > m.salary; 
 
 -- 32 Department Salary Difference 
 
 select * from employees1;
 select department, max(salary) as mx, min(salary) as mn, 
 max(salary) - min(salary) as diff from employees1 group by department;
 
 -- 33 Customers Who Purchased Every Product
 
select * from customers2;
select * from Projects.products4;
select * from Projects.sales3;
select c.cust_id,c.cust_name from customers2 c join sales3 s on c.cust_id = s.cust_id group by 
c.cust_id,c.cust_name having count(distinct prod_id) =(select count(distinct prod_id) from products4);

-- 34 Find the Longest Employee Tenure

select * from employees8;
select emp_id,emp_name,joining_date,datediff(curdate() , joining_date) as days 
from employees8 where joining_date = (select min(joining_date) from employees8);

-- 35 Orders With Above-Average Order Amount

select * from orders4;
select order_id, cust_id,amount from orders4 where amount > (select avg(amount) from orders4);

-- 36 Category With the Most Products

select * from products5;
select category, prod_cnt, rnk from (select category,count(*) as prod_cnt,dense_rank()
over(order by count(*) desc) rnk from products5 group by category) t where rnk =1;

-- 37 Employees With No Salary Change

select * from employees10;
select emp_id, min(salary) as mn from employees10 group by emp_id having min(salary) = max(salary);

-- 38 Detect Consecutive Login Days

select * from user_logins;
WITH login_cte AS (
SELECT user_id,login_date,ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY login_date) AS r FROM user_logins)
SELECT DISTINCT user_id FROM login_cte GROUP BY user_id, DATE_SUB(login_date, INTERVAL rn DAY)
HAVING COUNT(*) >= 3;

-- 39 Find the Second Order of Each Customer

select * from orders5;
select customer_id, order_id, order_date, amount from(select customer_id, order_id, order_date, amount, 
row_number()over(partition by customer_id order by order_date) as rn from orders5)t where rn=2;

-- 40 Calculate Percentage Contribution of Each Department

select * from employees11;
select department, dept_salary, sum(dept_salary) over() as Total, dept_salary * 100.0 /sum(dept_salary)
 over() as perc from (SELECT department,SUM(salary) AS dept_salary FROM employees11 GROUP BY department)t;
 
 -- 41 Department Hierarchy — Recursive CTE 
 
 select * from employees12;
 
WITH RECURSIVE employee_hierarchy AS (
    SELECT emp_id,emp_name,manager_id,1 AS level FROM employees12 WHERE manager_id IS NULL
UNION ALL
	SELECT e.emp_id,e.emp_name,e.manager_id,h.level + 1 AS level
FROM employees12 e INNER JOIN employee_hierarchy h ON e.manager_id = h.emp_id)
SELECT emp_id,emp_name,manager_id,level FROM employee_hierarchy ORDER BY level, emp_id;

-- 42  Find Employees Whose Salary Increased Continuously
select * from Salary_history;
select emp_id, salary,next_hke,diff from(select emp_id, salary,lag(salary)over(partition by emp_id) as 
next_hke, salary - lag(salary)over(partition by emp_id) as diff from Salary_history)t where diff >1;

-- 43 Top 3 Customers by Revenue in Each Year
select * from orders6;
select year(order_date) as Yr,customer_id, sum(amount) as total, dense_rank()over(partition by 
year(order_date) order by sum(amount) desc) as rnk from orders6 group by year(Order_date), customer_id; 

-- 44 Find Missing Dates in Daily Sales 
select * from daily_sales;
select sale_date, lag(sale_date)over(order by sale_date) as lg, datediff(sale_date, 
lag(sale_date)over(order by sale_date)) as diff from daily_sales;
WITH RECURSIVE date_series AS (
    -- Step 1: Start with the minimum sale date
SELECT MIN(sale_date) AS sale_date FROM daily_sales
    UNION ALL
    -- Step 2: Generate the next date
SELECT DATE_ADD(sale_date, INTERVAL 1 DAY) FROM date_series
    WHERE sale_date < (
SELECT MAX(sale_date) FROM daily_sales))
-- Step 3: Find dates that don't exist in daily_sales
SELECT ds.sale_date FROM date_series ds
LEFT JOIN daily_sales s ON ds.sale_date = s.sale_date
WHERE s.sale_date IS NULL ORDER BY ds.sale_date;

-- 45 Find the Longest Consecutive Login Streak

select * from user_logins1;
with temp as(
SELECT user_ID,Login_date,ROW_NUMBER() OVER (PARTITION BY user_ID ORDER BY Login_date) AS rn FROM user_logins1),
temp2 as (select user_ID,Login_date,DATE_SUB(login_date, INTERVAL rn DAY) AS GRP FROM temp),
temp3 as (select user_id,grp,count(*) as nos from temp2 group by user_id, grp)
select user_id, max(nos) as longest from temp3 group by user_id;

-- 46 Customers Who Bought the Same Products

select * from sales4;
select customer_id,count(distinct product_id) as cnt from sales4 group by customer_id 
having count(distinct product_id) = (select count(distinct product_id) as cnt from sales4);

-- 47 Running Percentage of Total Sales

select * from sales5;
SELECT sale_date,amount,SUM(amount) OVER(ORDER BY sale_date) AS running_total, ROUND(SUM(amount)
OVER (ORDER BY sale_date) * 100.0 / SUM(amount) OVER (),2) AS running_percentage FROM sales5 ORDER BY sale_date;

-- 48 Find Customers With Increasing Monthly Spending

select * from customer_monthly_sales;
with temp1 as (
select customer_id, amount,lag(amount)over(partition by customer_id) as prev_amnt from customer_monthly_sales)
select customer_id from temp1 where prev_amnt is not null group by customer_id having count(*) = sum(amount>prev_amnt);

-- 49 Find the Median Salary 

select * from employees13;
WITH temp AS (
    SELECT emp_id, emp_name, salary, ROW_NUMBER() OVER (ORDER BY salary) AS rn, COUNT(*) OVER () AS total_rows FROM employees)
SELECT AVG(salary) AS median_salary FROM temp WHERE rn IN (FLOOR((total_rows + 1) / 2),FLOOR((total_rows + 2) / 2));

-- 50 Identify Customers With a Complete Purchase Sequence

select * from orders7;
select * from customers3;
SELECT c.cust_id,c.cust_name, count(o.order_id) as cnt, max(o.order_date) as mx, min(o.order_date) as mn, 
datediff(max(o.order_date),min(o.order_date)) as diff from customers3 c 
left join orders7 o on c.cust_id = o.customer_id group by c.cust_id,c.cust_name having count(o.order_id)>=3;