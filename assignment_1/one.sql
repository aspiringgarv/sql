select * from superstore
where customer_name like '_a_d%';  -- ans 58
select * from superstore;
-- where order_date like '12%20';
 select * from superstore 
 where ship_mode not in ('Standard Class','First Class') and (ship_date Like '%21' or ship_date Like '%22' or  ship_date like '12/%/20');

select count(*) from superstore 
where customer_name   not like 'a%n';
select count(*) from superstore where profit <0;
select count(*) from superstore where profit = 0 or quantity < 3;
select count(*) from superstore where discount not in ('0') && region = 'South' ;
select * from superstore where category = 'Furniture' order by sales desc limit 5;
select count(*) from superstore where category in ('Furniture','Technology') and order_date like '%20';
select count(*) from superstore where order_date like '%20' and ship_date like '%21';

