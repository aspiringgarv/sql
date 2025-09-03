create table icc_world_cup
(
Team_1 Varchar(20),
Team_2 Varchar(20),
Winner Varchar(20)
);
INSERT INTO icc_world_cup values('India','SL','India');
INSERT INTO icc_world_cup values('SL','Aus','Aus');
INSERT INTO icc_world_cup values('SA','Eng','Eng');
INSERT INTO icc_world_cup values('Eng','NZ','NZ');
INSERT INTO icc_world_cup values('Aus','India','India');


-- 1- write a query to produce below output from icc_world_cup table.
-- team_name, no_of_matches_played , no_of_wins , no_of_losses
select mm.t,count(mm.t),
count(
case
when mm.t=mm.w then 1
end
)
from (select Team_1 as t,Winner as w from icc_world_cup  
union all
select Team_2 as t,Winner as w from icc_world_cup) as mm
group by mm.t;

-- write a query to print first name and last name of a customer using orders table(everything after first space can be considered as last name)
-- customer_name, first_name,last_name
select customer_name,substring(customer_name,1,locate(' ',customer_name)) as f_name, 
substring(customer_name,locate(' ',customer_name)+1,length(customer_name)-locate(' ',customer_name)) as l_name
from superstore;



-- dbt
create table drivers(id varchar(10), start_time time, end_time time, start_loc varchar(10), end_loc varchar(10));
insert into drivers values('dri_1', '09:00', '09:30', 'a','b'),('dri_1', '09:30', '10:30', 'b','c'),('dri_1','11:00','11:30', 'd','e');
insert into drivers values('dri_1', '12:00', '12:30', 'f','g'),('dri_1', '13:30', '14:30', 'c','h');
insert into drivers values('dri_2', '12:15', '12:30', 'f','g'),('dri_2', '13:30', '14:30', 'c','h');


select d1.id,count(1) as t_r,
sum(case 
when d2.id=d1.id && d2.id is not null then 1
else 0
end) as profit_ride
from drivers as d1
left join drivers d2 on d1.id = d2.id&&d1.end_loc=d2.start_loc &&d1.end_time = d2.start_time
group by d1.id;

-- more optimized
-- count doesnt count null
select d1.id,count(1) as t_r,
count(d2.id) as profit_ride
from drivers as d1
left join drivers d2 on d1.id = d2.id&&d1.end_loc=d2.start_loc &&d1.end_time = d2.start_time
group by d1.id;





-- write a query to print customer name and no of occurence of character 'n' in the customer name.
-- customer_name , count_of_occurence_of_n
select Customer_name,length(customer_name)-length(replace(Customer_name,'n','')) from superstore;



-- Q5
select 'category' as Cat,Category,sum(case when region='West' then sales else 0 end) as west,sum(case when region='East' then sales else 0 end) as east from superstore group by category
union all
select 'sub_category' as Cat,sub_category,sum(case when region='West' then sales else 0 end) as west,sum(case when region='East' then sales else 0 end) as east from superstore group by sub_category;


-- Q6
select nt.cc,count(nt.cc) from (select substring(order_id,1,2) as cc,count(*) as count from superstore
group by order_id) as nt group by nt.cc;

