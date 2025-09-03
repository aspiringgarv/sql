select * from superstore;
update superstore
set city = null
where order_id in ('CA-2020-161389' , 'US-2021-156909');

select count(*) as null_city from superstore
where city is null;

select sum(profit) as t_p,category,max(order_date) as maxi,min(order_date) as mini
from superstore
group by category;
select sub_category from superstore
group by sub_category
having  avg(profit)>max(profit)/2;


create table exams (student_id int, subject varchar(20), marks int);

insert into exams values (1,'Chemistry',91),(1,'Physics',91),(1,'Maths',92)
,(2,'Chemistry',80),(2,'Physics',90)
,(3,'Chemistry',80),(3,'Maths',80)
,(4,'Chemistry',71),(4,'Physics',54)
,(5,'Chemistry',79);



select student_id,marks,count(*) as cc from exams
where subject in ('Physics','Chemistry')
group by student_id,marks
having cc = 2;

select category,count(distinct product_id) from superstore
group by category;

select sub_category, sum(quantity)
from superstore
where region = 'West'
group by sub_category
order by sum(quantity) desc limit 5;

select sum(sales) from superstore
where order_date like '%20'
group by region,ship_mode;

-- database joins
select distinct (s.order_id) from superstore as s
inner join returns as r on r.order_id=s.order_id;


select o.orderid from orders as o
inner join returns r on o.oid = r.oid -- executed foirst 
inner join people as p o.region=p.region
; -- executed on the upper one


