-- Q1
with A as (
select category ,product_id,cast((case when length(order_date)=8 then substring(order_date,1,2) else substring(order_date,1,1) end) as Signed) as month,sum(sales) as ss from
superstore
group by category,product_id,cast((case when length(order_date)=8 then substring(order_date,1,2) else substring(order_date,1,1) end) as Signed)
order by category,product_id,cast((case when length(order_date)=8 then substring(order_date,1,2) else substring(order_date,1,1) end) as Signed)
),
B as(select *,sum(ss) over(rows between 2 preceding and current row) as sss from A),
C as(select *,
row_number() over(partition by B.category order by sss desc) as rn from B)
select * from C where rn<=3;
;
-- Q2
with A as(
select product_id,cast((case when length(order_date)=8 then substring(order_date,1,2) else substring(order_date,1,1) end) as Signed) as month,sum(sales) as ss from
superstore
group by product_id,cast((case when length(order_date)=8 then substring(order_date,1,2) else substring(order_date,1,1) end) as Signed)
order by product_id,cast((case when length(order_date)=8 then substring(order_date,1,2) else substring(order_date,1,1) end) as Signed)
),
B as
(select *,
lag(ss,1,ss) over(partition by product_id) prev from A),
C as
(select *,((B.ss-B.prev)/(B.prev*1.0)) as mom from B)
select product_id from C group by product_id having min(mom)>=0;

-- Q3
with A as (
select category ,cast((case when length(order_date)=8 then substring(order_date,1,2) else substring(order_date,1,1) end) as Signed) as month,sum(sales) as ss from
superstore
group by category,cast((case when length(order_date)=8 then substring(order_date,1,2) else substring(order_date,1,1) end) as Signed)
order by category,cast((case when length(order_date)=8 then substring(order_date,1,2) else substring(order_date,1,1) end) as Signed)
),
B as
(
select *,sum(ss) over(partition by category rows between 2 preceding and current row) roll from A)
select *,(roll-ss) from B
where ss>(roll-ss)&&(roll-ss) != 0;



