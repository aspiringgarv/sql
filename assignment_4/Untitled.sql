Select * from employee;
-- write a query to print emp name , their manager name and diffrence in their age (in days) 
-- for employees whose year of birth is before their managers year of birth
select e1.emp_name,e2.emp_name,datediff(e1.dob,e2.dob) from employee as e1
inner join employee as e2 on e1.manager_id=e2.emp_id
where year(e1.dob)>year(e2.dob);
-- write a query to find subcategories who never had any return orders in the month of november (irrespective of years)
select s1.Sub_Category from super2 as s1
left join returns as r1 on r1.order_id = s1.order_id
where r1.Returned is null
group by s1.Sub_Category
having s1.return_date  not like ('11%');
 -- orders table can have multiple rows for a particular order_id when customers buys more than 1 product in an order.
select s1.order_id from super2 as s1
inner join super2 as s2 on s1.order_id = s2.order_id
group by s1.order_id
having count(s1.order_id)=1;
-- write a query to print manager names along with the comma separated list(order by emp salary) of all employees directly reporting to him.
select e2.emp_name ,group_concat(distinct e1.emp_name separator ',') from employee as e1 
inner join employee as e2 on e1.manager_id = e2.emp_id
group by e2.emp_name;
--  write a query to get number of business days between order_date and ship_date (exclude weekends). 
-- Assume that all order date and ship date are on weekdays only
select 5*(datediff(order_date,ship_date)/7)+ from super2 as s2;

-- dbt

-- write a query to print 3 columns : category, total_sales and (total sales of returned orders)
-- 7- write a query to print below 3 columns
select category as c2,sum(sales),
sum(case when r1.Returned  is null then s1.sales
else 0
end) as s2
from super2 as s1 
left join returns as r1 on s1.order_id = r1.order_id
group by Category;

select * from super2;
-- 7- write a query to print below 3 columns
-- category, total_sales_2019(sales in year 2019), total_sales_2020(sales in year 2020)
select category as c2,sum(sales),
sum(case when s1.order_date like('%/15')  then s1.sales
else 0
end) as t_s_2015,
sum(case when s1.order_date like('%/14')  then s1.sales
else 0
end) as t_s_2014
from super2 as s1 
left join returns as r1 on s1.order_id = r1.order_id
group by Category;

-- write a query print top 5 cities in west region by average no of days between order date and ship date.

select city from super2
where region = 'West'
order by avg(datediff(ship_date,order_date)) desc limit 5;

-- write a query to print emp name, manager name and senior manager name (senior manager is manager's manager)

select  e1.emp_name,e2.emp_name,e3.emp_name from employee as e1
inner join employee as e2 on e1.manager_id = e2.emp_id
inner join employee as e3 on e2.manager_id = e3.emp_id;


select * from employee;