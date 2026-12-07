delimiter //
create function DEM_THANG()
returns int
begin
    declare max_months int;
    select max(
        case 
            when day('2019-01-01') > day(thoi_gian_dang)
			then timestampdiff(month, thoi_gian_dang, '2019-01-01') - 1
            else timestampdiff(month, thoi_gian_dang, '2019-01-01')
        end
    )
    into max_months
    from post
    where thoi_gian_dang < '2019-01-01';
    
    return ifnull(max_months, 0);
end;
//
delimiter ;
drop function max_months_since_post;
select DEM_THANG();
