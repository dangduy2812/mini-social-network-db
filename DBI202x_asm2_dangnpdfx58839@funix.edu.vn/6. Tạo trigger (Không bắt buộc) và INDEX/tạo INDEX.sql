
create index id_xetDuyet on post(xet_duyet);
-- xét duyệt được dùng nhiều bởi reposter 
-- Nếu có hàng ngàn bài viết, index giúp truy vấn chỉ cần đọc đúng các hàng xet_duyet = 1, không cần quét toàn bảng.
create index id_luotxem on post(luot_xem);
-- dùng nhiều bởi user 
-- thường dùng để sắp xếp bài viết theo lượt xem , tạo index giúp hệ thống sắp xếp nhanh hơn 
create index id_nguoi_va_tg on comment(nguoi_comment, time_comment);
-- trong 1 mạng xã hội như facebook , user thường cần tìm kiếm 1 số thông tin ví dụ như :
-- Thống kê số comment/ngày
-- Kiểm tra lịch sử bình luận của một user

SHOW INDEX FROM POST;
SHOW INDEX FROM comment;

SELECT * FROM POST WHERE XET_DUYET = 1;
SELECT * FROM POST WHERE LUOT_XEM > 30;
SELECT * FROM COMMENT WHERE NGUOI_COMMENT = 1 AND TIME_COMMENT > '2018-06-08' ;

