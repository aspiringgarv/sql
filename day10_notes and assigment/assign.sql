
-- Q1
with A as(
select *,row_number() over(partition by DEPT_ID order by salary desc,emp_age asc) as rnn
from employee), B as
(select dept_id,count(*) as cn from employee
group by dept_id)
select *  from A
left join B on A.dept_id = B.dept_id
where (A.rnn=3 and B.cn>=3)or (A.rnn=1 and B.cn<3);

-- Q2
with 
A as
(select product_id,sum(sales) as sales,region from superstore
group by product_id,region),
B as
(select *,row_number() over(partition by A.region order by A.sales desc) as rn from A),
C as 
(select region,count(*) as cn from
A group by region)
select B.product_id,B.sales,B.rn from B left join C on B.region=C.region
where B.rn<=3 OR B.rn>C.cn-3;

-- Q3
with A as(select sub_category,sales,order_date,
lead(sales,1) over(partition by sub_category order by order_date desc) as le
from superstore
where order_date like '%/1/20')
,B as
(select sub_category,((A.le-A.sales)/(A.sales*1.0)) maxi from A where A.le is not null group by sub_category )
select * from B order by B.maxi desc limit 1;

-- Q4
with A as(
select category as c,product_id as p,sum(sales) as sales,substring(order_date,(length(order_date)-1),2) as year  from superstore
group by category,product_id,substring(order_date,(length(order_date)-1),2)),
B as(
select * ,lag(sales,1) over(partition by A.c order by A.year) as ls from A),
C as
(select B.c,B.p,rank() over(partition by B.c order by (sum(-B.ls+B.sales)/(1.0*(B.ls)))) as rn from B
where B.year = '20')
select * from C
where rn<=3;
 -- dbt
 
 
 
 
 
 create table call_start_logs
(
phone_number varchar(10),
start_time datetime
);
insert into call_start_logs values
('PN1','2022-01-01 10:20:00'),('PN1','2022-01-01 16:25:00'),('PN2','2022-01-01 12:30:00')
,('PN3','2022-01-02 10:00:00'),('PN3','2022-01-02 12:30:00'),('PN3','2022-01-03 09:20:00');



create table call_end_logs
(
phone_number varchar(10),
end_time datetime
);
insert into call_end_logs values
('PN1','2022-01-01 10:45:00'),('PN1','2022-01-01 17:05:00'),('PN2','2022-01-01 12:55:00')
,('PN3','2022-01-02 10:20:00'),('PN3','2022-01-02 12:50:00'),('PN3','2022-01-03 09:40:00')
;

with A as
(select *,row_number() over(partition by phone_number order by start_time) as rn from call_start_logs),
B as
(select *,row_number() over(partition by phone_number order by end_time) as rn from call_end_logs)
select *,timediff(time(B.end_time),time(A.start_time))as duration from A inner join B on (A.phone_number=B.phone_number) and A.rn = B.rn;


