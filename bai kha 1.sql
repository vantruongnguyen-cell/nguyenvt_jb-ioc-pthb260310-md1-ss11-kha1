create table flights(
	flight_id serial primary key,
	flight_name varchar(100),
	available_seats int
);

create table bookings (
	booking_id serial primary key,
	flight_id int references flights(flight_id),
	customer_name varchar(100)
);

insert into flights( flight_name , available_seats) values
('VN123', 3),
('VN456', 2);

begin;

-- Giảm số ghế của VN123 (flight_id = 1)
update flights
set available_seats = available_seats - 1
where flight_name = 'VN123';

-- Thêm booking
insert into bookings(flight_id, customer_name)
values (1, 'Nguyen Van A');

commit;

select * from flights;
select * from bookings;

begin;

-- Giảm ghế (vẫn chạy)
update flights
set available_seats = available_seats - 1
where flight_name = 'VN123';

-- Lỗi: flight_id không tồn tại (ví dụ 999)
insert into bookings(flight_id, customer_name)
values (999, 'Nguyen Van A');

-- Hủy toàn bộ
rollback;

select * from flights;
select * from bookings;


