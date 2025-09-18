delimiter $$
create procedure get_post()
begin 
select * from post where xet_duyet = true ;
end $$
delimiter ;
call get_post();
drop procedure get_post;