-- write a query to get region wise count of return orders
select region,count(*) from super2 as s
inner join returns as r on s.order_id = r.order_id
group by region;

-- write a query to get category wise sales of orders that were not returned
select category,sum(s.sales) from super2 as s
left join returns as r on s.order_id = r.order_id
where r.Returned is NULL
group by category;

-- write a query to print dep name and average salary of employees in that dep
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dep_id INT
);
CREATE TABLE departments (
    dep_id INT PRIMARY KEY,
    dep_name VARCHAR(50)
);
INSERT INTO employees (emp_id, emp_name, salary, dep_id)
VALUES
(1, 'Alice', 50000, 101),
(2, 'Bob', 60000, 101),
(3, 'Charlie', 70000, 102),
(4, 'David', 80000, 102),
(5, 'Eve', 90000, 103);

INSERT INTO departments (dep_id, dep_name)
VALUES
(101, 'HR'),
(102, 'Engineering'),
(103, 'Sales');

update  employees as e
set e.salary = 50000
where e.emp_id = 2;
insert into departments (dep_id,dep_name)
Values
(105,'Sala');
select d.dep_name,avg(e.salary) from departments as d
inner join employees as e on e.dep_id = d.dep_id
group by d.dep_name;
-- write a query to print dep name for which there is no employee
select distinct(d.dep_name) from departments as d
left join employees as e on e.dep_id = d.dep_id
where e.emp_id is null;
-- write a query to print employees name for which dep id is not avaiable in dept table
select distinct(d.dep_name) from employees as e
left join departments as d on e.dep_id = d.dep_id
where d.dep_id is null;
-- write a query to print dep names where none of the emplyees have same salary.
select d.dep_name from departments as d
inner join employees as e on e.dep_id = d.dep_id 
group by (d.dep_name)
having count(salary) = count(distinct(salary));

-- write a query to print sub categories where we have all 3 kinds of returns (others,bad quality,wrong items)
select s.Sub-Category from super2 as s
inner join returns as r on r.order_id = s.order_id
group by s.Sub-Category
having r.return_type in ('others','bad quality','wrong items');
-- write a query to find cities where not even a single order was returned
select s.City,count(*) from super2 as s
left join returns as r on r.order_id = s.order_id
where r.Returned is null
group by s.City;
-- write a query to find top 3 subcategories by sales of returned orders in east region
select s.Sub_Category,sum(s.sales) from super2 as s
inner join returns as r on r.order_id = s.order_id
where s.Region = 'East'
group by s.Sub_Category
order by sum(s.Sales) desc limit 3;

-- done


