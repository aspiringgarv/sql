
delimiter //
create function n_b_d(srt_date date,end_date date) returns int
deterministic
begin
declare a date;
declare b date;
if weekday(srt_date)=5 then
set a =  srt_date + interval  2 day;
elseif weekday(srt_date)=6  then 
set a =  srt_date + interval  1 day;
else
set a = srt_date;
end if;
if weekday(end_date)=5  then
set b =  end_date + interval  2 day;

elseif weekday(end_date)=6  then 
set b =  end_date + interval  1 day;
else
set b = end_date;
end if;

return (Datediff(b,a)-2*(Datediff(b,a)/7));
end //
delimiter ;

drop function n_b_d;
select n_b_d(cast('2022-12-18' as date),cast('2022-12-24' as date));
