create table comment_stats(
id_user int,
comment_date date,
comment_count int default 1,
primary key (id_user,comment_date) 
);

delimiter $$ 
create trigger count_cmt 
after insert on comment 
for each row
begin 
insert into comment_stats(id_user, comment_date,comment_count)
value(new.nguoi_comment, date(new.time_comment),1)
ON DUPLICATE KEY UPDATE comment_count = comment_count + 1;
end $$
delimiter ;
-- kiểm tra 
SELECT * FROM comment_stats ORDER BY ID_USER, COMMENT_DATE;

-- SET SQL_SAFE_UPDATES = 0;
INSERT INTO COMMENT (TIME_COMMENT, NOI_DUNG, NGUOI_COMMENT)
VALUES ('2018-06-08 14:30:00', 'TEST COMMENT', 2);
INSERT INTO COMMENT (TIME_COMMENT, NOI_DUNG, NGUOI_COMMENT)
VALUES ('2018-07-08 14:30:00', 'TEST COMMENT', 1);
INSERT INTO COMMENT (TIME_COMMENT, NOI_DUNG, NGUOI_COMMENT)
VALUES ('2018-08-08 14:30:00', 'TEST COMMENT', 1);
SELECT * FROM COMMENT_STATS WHERE ID_USER = 1;
DELETE FROM COMMENT_STATS WHERE COMMENT_DATE = '2018-06-08';
DELETE FROM COMMENT WHERE NOI_DUNG = 'TEST COMMENT';

