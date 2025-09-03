
create database namaste_sql;
-- select order by etc
create table amazon_orders(
order_id integer,
order_date date,
product_name varchar(50),
total_price decimal(10,2),
payment_method varchar(20)
);
 insert into amazon_orders values(1,'2022-10-01','Baby_Milk',30.5,'upi');
  insert into amazon_orders values(2,'2022-11-01','Baby_Milk',30.5,'upi');
   insert into amazon_orders values(3,'2022-10-31','Baby_Milk',30.5,'upi');
   delete from amazon_orders;
 select  product_name,order_date from amazon_orders order by product_name desc,order_date desc;
 
 
 -- constraints
 create table a_o(
order_id integer not null unique,
order_date date,
product_name varchar(50),
total_price decimal(10,2),
payment_method varchar(20) check (payment_method in ('upi','cc')),
category varchar(20) default 'kacha',
primary key (order_id) -- is unique + notnull
);
alter table a_o add constraint check (payment_method in ('upi','cc'));
drop table a_o;
-- throws error
insert into a_o values(null,'2022-10-01','Baby_Milk',30.5,'upi');
 insert into a_o values(1,'2022-10-01','Baby_Milk',30.5,'ll');
 -- works fine
 -- use default
 insert into a_o 
 (order_id,
order_date ,
product_name ,
total_price ,
payment_method
)
 values(2,'2022-10-01','Baby_Milk',30.5,'upi');
 
 -- throw error
  insert into a_o 
 (order_id,
order_date ,
product_name ,
total_price ,
payment_method
)
 values(null,'2022-10-01','Baby_Milk',30.5,'upi');
select * from a_o;
 -- filtered delete
 delete from a_o where order_id=1;
-- update 
update a_o
set product_name = 'garv'
where order_id =1;
-- multicolumn update
update a_o
set product_name = 'garv',payment_method = 'upi'
where order_id =1;



-- filters
select * from a_o
where order_id = 1;

select * from a_o
where order_date between '2020-10-12' and '2020-10-15';


select * from a_o 
where id in (1,2,3,4);

select * from a_o 
where id not in (1,2,3,4);

select * from a_o 
where payment_method > 'upi'; -- lexiographic comparison
-- new column
SELECT  *,profit/sales as ratio,current_date() as curr_time
FROM superstore_orders;
-- pattern matching
select superstore_orders.Customer_Name from superstore_orders where Customer_Name like 'c%'; -- start
select superstore_orders.Customer_Name from superstore_orders where Customer_Name like '%y'; -- end
select superstore_orders.Customer_Name from superstore_orders where Customer_Name like '%r%'; -- between
select superstore_orders.Customer_Name from superstore_orders where Customer_Name like 'b%n'; -- start and end with
select superstore_orders.Customer_Name from superstore_orders where Customer_Name like '_a%n'; -- 2nd b and betweeen any thing and last n
select superstore_orders.Customer_Name from superstore_orders where Customer_Name like '_[co]n'; -- second characer c or o
select superstore_orders.Customer_Name from superstore_orders where Customer_Name like '_[^abo]n'; -- second characer not abo
select superstore_orders.Customer_Name from superstore_orders where Customer_Name like 'b[a-z]n'; -- second characer form a till z
-- uppercase
select *,upper(Customer_Name) as cst from superstore_orders;

-- table column refrencing to other coumn in ame table
CREATE TABLE EMPLOYEE (
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(50),
    DEPT_ID INT,
    SALARY DECIMAL(10,2),
    MANAGER_ID INT,
    EMP_AGE INT
);
-- manager id refrencing to employee id
INSERT INTO EMPLOYEE (EMP_ID, EMP_NAME, DEPT_ID, SALARY, MANAGER_ID, EMP_AGE) VALUES
(1, 'Alice', 100, 60000, 4, 30),
(2, 'Bob', 100, 55000, 5, 28),
(3, 'Charlie',100 , 70000, 4, 35),
(4, 'David', 100, 50000, 2, 26),
(5, 'Eve', 200, 75000, 6, 40),
(6, 'Frank', 200, 62000, 2, 33),
(7, 'Grace', 200, 48000, 2, 27),
(8, 'Henry', 200, 72000, 2, 38),
(9, 'Henry_tata', 300, 72000, 6, 38),
(10, 'Henry_tata', 500, 72000, 6, 38),
(11, 'Henry_tata', 500, 72000, 6, 38);

drop table employee;
-- manager name of each employee

select * from employee;

select e1.emp_name,e2.emp_name from employee as e1
inner join  employee as e2  on e1.manager_id = e2.emp_id ;

-- employ_salary > manager salary
select e1.emp_name,e2.emp_name from employee as e1
inner join  employee as e2  on e1.manager_id = e2.emp_id 
where e1.salary > e2.salary;

-- get all employe of department
select dept_id,group_concat(emp_name) as list_of_emp from employee
group by dept_id;



-- string fxns
-- len()
select order_id,customer_name,length(customer_name) as name_len
from super2;
-- left
select order_id,customer_name,left(customer_name,5) as name_len
from super2;
-- right
select order_id,customer_name,right(customer_name,5) as name_len
from super2;
-- substring
 select order_id,customer_name,substring(order_id,4,4) as name_len
from super2;
-- first occurence of a character
select order_id,customer_name,locate('n',customer_name) as name_len
from super2;
-- concat 2 columns
select order_id,customer_name,concat(order_id,' ',customer_name) as name_len
from super2;

 select order_id,customer_name,order_id+'-'+customer_name as name_len
from super2;
-- replace fxn
select replace(order_id,'CA','PB') from super2;
-- reverse
select reverse(order_id) from super2;
-- trim --> remove leading and trainling spaces
select trim('    hella     ') from super2;
-- if null then replace
select ifnull(city,'rajpura') from super2;
-- coalease like is null
select coalesce(city,state,'unknown') from super2;
-- union union all
create table order_w
(
order_id int,
order_dir varchar(20)
);
insert into  order_w (order_id,order_dir) values
(1,'west'),
(2,'west');
create table order_e
(
order_id int,
order_dir varchar(20)
);
insert into   order_e (order_id,order_dir) values

(3,'east'),
(4,'east');


select * from order_w
union all
select* from order_e;


insert into
 order_e (order_id,order_dir) values
(1,'west');

-- union
select * from order_w
union 
select * from order_e;


select * from order_w
intersect
select * from order_e;


-- minus
select * from order_w
except 
select * from order_e;




-- views
create view superstore_vw as
select * from superstore;

select * from superstore_vw;




create table emp(
emp_name varchar(20),
emp_id varchar(20),
dept_id int references departments(dept_id)
);



-- auto increment
create table ee (
id int auto_increment primary key,
namee varchar(10)
);

insert into ee (id,namee) values (10,'garv');
insert into ee (namee) values ('garvww');
select * from ee;


-- adjust increment
alter table ee auto_increment=100;
insert into ee (namee) values ('garvwwddd');


-- sql subqueries and cte
select avg(mmt.total_sales_per_order) from 
(select order_id,sum(sales) as total_sales_per_order from superstore
group by order_id) as mmt;
-- the one in employe whose depth id inot in dept table
select * from employee
where dept_id not in(select dept_id from departments);
-- avg salary per department
select e2.EMP_NAME,e2.Dept_id,a.aa from employee as e2
inner join
(select Dept_ID,avg(salary) as aa from 
employee group by DEPT_ID) as a on a.dept_id = e2.dept_id;

-- window analytical fxn
select *
,row_number() over(partition by dept_id order by salary asc) as rn from employee;
-- in each deprt the higest salary employee
select * from
(select * ,
row_number() over(partition by dept_id order by salary asc) as rn from employee) as A
where A.rn<=2;
-- rank
select * from
(select * ,
rank() over(partition by dept_id order by salary asc) as rn from employee) as A
where A.rn<=2;

-- select top 2 selling products from each category
With A as(
select category,product_id,sum(sales) as ss from superstore
group by category,product_id),
rank_by  as (select *,rank() over(partition by category order by A.ss desc) as rn from A)
select * from rank_by where rank_by.rn<=5;

-- lead
select *,lead(emp_id,1) over (order by salary desc) from employee;
select *,lead(emp_id,1,emp_age) over (order by salary desc) from employee; -- setting default as age of employee
select *,lead(emp_id,1) over (partition by dept_id order by salary desc) from employee;-- now it is using partition by also

-- agg in window fxn
select *,avg(salary) over(partition by dept_id) as avg_sal from employee;

-- takes running sum if order by has duplicates it treat it as one
select *,sum(salary) over(partition by dept_id) as summ ,sum(salary) over(partition by dept_id order by emp_age) as run_summ from employee;

-- roolling sum
select *,sum(salary) over(partition by dept_id rows between 2 preceding and current row) as summ from employee;

-- between 1 prev and next
-- [prev,current,next]
select *,sum(salary) over(partition by dept_id rows between 1 preceding and 1 following) as summ from employee;




-- sum between5 th following and 10th following
select *,sum(salary) over(order by emp_id rows between 5 following and 10 following) as summ from employee;
-- sum between all preceeding and current
select *,sum(salary) over(order by emp_id) as summ from employee;


select *,sum(salary) over(order by emp_id rows between unbounded preceding and current row) as summ from employee;
-- both are same 

-- total salary
select *,sum(salary) over(partition by dept_id) as summ from employee;
select *,sum(salary) over(partition by dept_id order by emp_id rows between unbounded preceding and unbounded following) as summ from employee;
-- first value and last values
select *,first_value(salary) over(order by salary),last_value(salary) over(order by salary)  from employee; -- last value  give tilll current row
-- to get exactly last
select *,first_value(salary) over(order by salary),last_value(salary) over(order by salary rows between unbounded preceding and unbounded following)  from employee;
-- procedure
-- CREATE PROCEDURE get_student (IN var1 INT)  
-- BEGIN  
--     SELECT * FROM student_info LIMIT var1;  
--     SELECT COUNT(stud_code) AS Total_Student FROM student_info;    
-- END
create procedure spemp  ()
select * from employee;
call spemp;
-- with parameters
create procedure spemp1  (in sala INT)
select * from employee where salary > sala;
call spemp1(60000);
-- correct syntax + more parameters
Drop procedure spemp1;

DELIMITER //
create PROCEDURE spemp1(IN sala INT, IN d_id INT)
BEGIN
    SELECT * FROM employee 
    WHERE salary > sala AND dept_id = d_id;
END //
DELIMITER ;
call spemp1(60000,300);
-- multiple select
DELIMITER //
create PROCEDURE spemp2(IN sala INT, IN d_id INT)
BEGIN
    SELECT * FROM employee 
    WHERE salary > sala AND dept_id = d_id;
   select * from superstore;
END //
DELIMITER ;

call spemp2(60000,300);
-- decalre variables
drop procedure p3

delimiter //
create procedure p3 (in d_id int)
begin
declare cn Int;
select  count(1) into cn from employee where d_id = dept_id;
if(cn=0) then 
select 'no emp' as message;
else 
select  *  from employee where d_id = dept_id;
end if;
end//
delimiter ;
call p3(600);

-- out put variabl
drop procedure p4;
delimiter //
create procedure p4 (in d_id int,out agg int)
begin
declare cn Int;
select  count(1) into cn from employee where d_id = dept_id;
if(cn=0) then 
select 'no emp' as message;
else 
select cn into agg;
-- select  *  from employee where d_id = dept_id; 
end if;
end//
delimiter ;


set @output = 0;
call p4(100,@output);
select @output as result;
 
 
 
 -- fxn
 delimiter //
 create function mul(a int,b int) returns int
 deterministic
 begin
 return a*b;
 end//
 delimiter ;
 
select mul(224,556) as multiply;

-- pivot data my sql donot has inbuilt pivot
select * from superstore;
select * from 
(select category,cast((case when length(order_date)=8 then substring(order_date,7,2) else substring(order_date,6,2)end) as Signed) as year from superstore
) as t1
pivot(
sum(sales) for year in ([20],[21]) 
) as t2;

-- create table form queries
CREATE TABLE badastore AS 
SELECT * FROM superstore;CREATE TABLE badastore AS 
SELECT * FROM superstore;
