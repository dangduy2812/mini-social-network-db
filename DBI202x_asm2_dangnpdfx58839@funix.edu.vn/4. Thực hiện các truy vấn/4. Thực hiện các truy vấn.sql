use ass2;
select * from post;
select * from managers;

select * from post where luot_xem > 20 ;

select * from post where xet_duyet = true order by tieu_de asc;

select c.nguoi_comment, u.account_name, c.noi_dung
from users u
join comment c on u.id_user = c.nguoi_comment
order by nguoi_comment asc;

select * from post where noi_dung like 'n%';

create view view_duyet as 
select p.* 
from post p 
join managers m on p.nguoi_duyet = m.id_mng
where p.xet_duyet = true ;

create view cmt_view as
select c.*, u.account_name
from comment c 
join users u on c.NGUOI_COMMENT = u.id_user
order by id_comment asc;

