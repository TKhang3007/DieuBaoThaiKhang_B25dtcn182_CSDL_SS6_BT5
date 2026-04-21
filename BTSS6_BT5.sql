create database ss6_bt5;
use ss6_bt5;

create table rooms (
    room_id int auto_increment primary key,
    room_name varchar(100)
);

create table bookings (
    booking_id int auto_increment primary key,
    room_id int,
    status varchar(50)
);

insert into rooms (room_name)
values
('standard'),
('deluxe'),
('suite'),
('vip'),
('family');

insert into bookings (room_id, status)
values
(1, 'completed'),
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(NULL, 'completed'); -- bay NULL
/* Bay du lieu xay ra khi dung NOT IN voi du lieu co chua NULL. Vi du, neu viet WHERE room_id NOT IN (SELECT room_id FROM bookings) va trong bang bookings co mot gia tri NULL,
thi bieu thuc se tro thanh room_id != 1 AND room_id != 2 ... AND room_id != NULL.
Trong SQL, so sanh voi NULL khong tra ve dung hay sai ma tra ve UNKNOWN.
Khi trong menh de WHERE co UNKNOWN thi dieu kien khong duoc chap nhan, dan den viec tat ca cac dong deu bi loai va ket qua co the bang 0, du du lieu thuc te la dung.

De khac phuc, co the loc bo NULL trong subquery bang cach them dieu kien WHERE room_id IS NOT NULL.
Cach tot hon la su dung LEFT JOIN ket hop voi IS NULL, tuc la noi bang rooms voi bookings theo room_id, sau do loc cac dong ma bookings.room_id la NULL.
Cach nay an toan hon va duoc dung pho bien trong thuc te vi tranh duoc loi lien quan den NULL. */

-- code SQL an toan va toi uu:
select 
    r.room_id,
    r.room_name
from rooms r
left join bookings b 
    on r.room_id = b.room_id
where b.room_id is null;