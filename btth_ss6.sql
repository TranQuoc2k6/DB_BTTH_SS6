create database btth_ss6;
use btth_ss6;

create table users (
	user_id int primary key,
    user_name varchar(100)
);

INSERT INTO users VALUES 
(1,'Nguyễn Văn A'), 
(2,'Trần Thị B'), 
(3,'Lê Văn C'), 
(4,'Phạm Minh D'), 
(5,'Hoàng Gia E'),
(6,'Vũ Hải F'), 
(7,'Đặng Thu G'), 
(8,'Bùi Quang H'), 
(9,'Đỗ Thùy I'), 
(10,'Ngô Bảo K'),
(11,'Lý Triều L'), 
(12,'Phan Nam M'), 
(13,'Trịnh Văn N'), 
(14,'Hồ Xuân O'), 
(15,'Trương Mỹ P'),
(16,'Đinh Quang Q'), 
(17,'Lương Gia R'), 
(18,'Võ Văn S'), 
(19,'Diệp Lan T'), 
(20,'Cao Minh U');

create table hotels (
	hotel_id int primary key,
    hotel_name varchar(100) not null,
    star_rating int check (star_rating between 1 and 5)
);

INSERT INTO Hotels VALUES 
(101, 'Sheraton',5), 
(102,'InterContinental',5), 
(103, 'Pullman',5), 
(104,'Park Hyatt',5), 
(105, 'Marriott',5),
(106, 'Novotel',4), 
(107, 'Liberty Central',4), 
(108, 'Muong Thanh',4), 
(109, 'Vissai',4), 
(110, 'Edenstar',4),
(111, 'Ibis',3), 
(112, 'A25 Hotel',3), 
(113, 'Little Hanoi',3), 
(114, 'Floral Hotel',3), 
(115,'Lavender',3),
(116, 'RedDoorz Lux',4), 
(117, 'Vinpearl Resort',5), 
(118, 'FLC Luxury',5), 
(119, 'Boutique Hotel',3), 
(120, 'Rex Hotel',5);

create table bookings (
	booking_id int primary key,
    user_id int,
    foreign key (user_id) references users(user_id),
    hotel_id int,
    foreign key (hotel_id) references hotels(hotel_id),
	price decimal(12,0),
    status varchar(100)
);

INSERT INTO Bookings VALUES 
(1,1,101,30000000,'COMPLETED'), 
(2,1,102,25000000,'COMPLETED'), 
(3,1,106,60000000,'COMPLETED'),                           
(4,2,103,55000000,'COMPLETED'),                             
(5,3,101,10000000,'COMPLETED'), 
(6,3,101,-2000000,'COMPLETED'), 
(7,4,117,70000000,'COMPLETED'),                           
(8,5,108,12000000,'COMPLETED'), 
(9,5,109,40000000,'COMPLETED'), 
(10,6,120,45000000,'COMPLETED'), 
(11,6,101,10000000,'COMPLETED'),
(12,7,111,5000000,'PENDING'),                                
(13,8,104,80000000,'COMPLETED'),                            
(14,9,105,15000000,'COMPLETED'), 
(15,9,117,40000000,'COMPLETED'),
(16,10,110,51000000,'COMPLETED'),                            
(17,11,102,20000000,'COMPLETED'),
(18,12,103,10000000,'COMPLETED'),
(19,1,101,5000000,'COMPLETED'),                               
(20,13,120,90000000,'COMPLETED');

select u.user_name, h.star_rating, h.hotel_id, sum(price) as total_price 
from bookings as b
inner join users as u
on b.user_id = u.user_id
inner join hotels as h
on b.hotel_id = h.hotel_id
where b.status = 'COMPLETED' and b.price >= 0
group by u.user_name, h.star_rating, h.hotel_id
having total_price > 50000000
order by star_rating desc, total_price desc;

-- Giải thích rõ bạn sẽ GROUP BY theo những cột nào để đảm bảo 1 khách hàng có thể xuất hiện 2 dòng
-- (1 dòng cho tổng chi tiêu ở KS 4 sao, 1 dòng cho tổng chi tiêu ở KS 5 sao).

-- group by cột hotel_id có nghĩa : gộp các khách sạn có mã giống nhau mcủa khách hàng đó vào 1 hàng

-- Có những đơn hàng được hoàn tiền 1 phần nên total_price bị lưu là số âm (-2.000.000). Bạn xử lý dữ liệu rác này ở WHERE hay HAVING để tối ưu? 
-- Sử lí dữ liệu rác này nên ở WHERE sẽ tối ưu hơn vì dữ liệu này là các dữ liệu thô