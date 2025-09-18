delimiter $$
create procedure date_approve_befor()
begin
select * from post where 
XET_DUYET = false and date(thoi_gian_dang) < '2018-02-01' ;
end $$
delimiter ;
call date_approve_befor();
drop procedure date_approve_befor;


