create database StudentManagement;

use StudentManagement;

create table students(
student_id int auto_increment primary key,
student_name varchar (100) not null,
email varchar(100) unique not null,
phone varchar(15),
address varchar (255)
);

create table courses(
course_id int auto_increment primary key,
course_name varchar (100) not null,
description text,
credits int check (credits >0)
);

create table enrollments(
enrollment_id int auto_increment primary key,
student_id int,
foreign key (student_id) references students(student_id),
course_id int,
foreign key (course_id) references courses(course_id),
score decimal (4,2) check (score >= 0 and score <= 10),
enrollment_date date 
);


insert into students( student_name, email, phone, address) values
('Nguyen Van An', 'an@example.com', '0901111111', 'Ha Noi'),
('Tran Thi Bich', 'bich@example.com', '0902222222', 'Hai Phong'),
('Le Van Cuong', 'cuong@example.com', '0903333333', 'Da Nang'),
('Nguyen Thi Dung', 'dung@example.com', '0904444444', 'Hue'),
('Pham Van Em', 'em@example.com', '0905555555', 'TP HCM'),
('Hoang Thi Phuong', 'phuong@example.com', '0906666666', 'Can Tho'),
('Ngo Van Giang', 'giang@example.com', '0907777777', 'Ha Noi'),
('Vu Thi Hoa', 'hoa@example.com', '0908888888', 'Nam Dinh'),
('Bui Van Hung', 'hung@example.com', '0909999999', 'Ha Noi'),
('Nguyen Van Khoi', 'khoi@example.com', '0910000000', 'TP HCM');

insert into courses(course_name,description,credits) values
('Co so du lieu', 'Nhap mon SQL', 3),
('Lap trinh Web', 'HTML, CSS, JS', 3),
('Cau truc du lieu', 'Giai thuat C++', 4),
('He dieu hanh', 'Linux, Windows', 3),
('Mang may tinh', 'TCP/IP', 3),
('Tri tue nhan tao', 'AI basics', 4),
('Ky thuat phan mem', 'Quan ly du an', 3),
('Toan cao cap', 'Toan A1', 4),
('Vat ly dai cuong', 'Vat ly co ban', 3),
('Lich su my thuat', 'Mon tu chon', 2);

insert into enrollments(student_id,course_id,score,enrollment_date) values
(1, 1, 8.5, '2024-01-10'),
(2, 2, 7.0, '2024-01-11'),
(3, 3, 9.0, '2024-01-12'),
(4, 4, 6.5, '2024-01-13'),
(5, 5, 8.0, '2024-01-14'),
(6, 6, 5.5, '2024-01-15'),
(7, 7, 9.5, '2024-01-16'),
(8, 8, 4.0, '2024-01-17'),
(9, 9, 7.5, '2024-01-18'),
(10, 10, 1.5, '2024-01-19');

-- câu 3 cập nhật dữ liệu 
-- 1. cập nhật số tín chỉ (credits) của môn học "Lap trinh Web' thành 4
update courses
set credits = 4
where course_name = 'Lap trinh Web';

-- 2.cập nhật điểm số (score) của sinh viên có student_id = 1 (Nguyen Van An) thành 9.0.
update enrollments
set score = 9.0
where student_id = 1;

-- câu 4: cập nhật dữ liệu
-- 1. xóa các bản ghi trong bảng Enrollments có điểm số (score) nhỏ hơn 2.0.
delete from enrollments
where score < 2.0;

-- 2. xóa môn học "Lich su my thuat" (Course ID 10) khỏi bảng Courses.
delete from courses
where course_id = 10;

-- Câu 5: truy vấn cơ bản
-- 1. Lấy ra danh sách sinh viên có quê quán (address là "Ha Noi"
select *
from students
where address = 'Ha Noi';

-- 2. Lấy ra danh sách các môn học có số tín chỉ (credits) lớn hơn 3
select *
from courses
where credits > 3;

-- 3. Tìm kiếm các môn học có tên bắt đầu bằng chữ "C"
select *
from courses
where course_name like 'C%';

-- 4.Lấy ra danh sách điểm số (score) trong khoảng từ 6.0 đến 8.0.
select *
from enrollments
where score between 6.0 and 8.0;
  
-- 5. Lấy ra 3 sinh viên có mã sinh viên (student_id) cao nhất
select *
from students
order by student_id desc
limit 3;


-- câu 6: truy vấn nhiều bảng
-- 1. Lấy ra danh sách gồm: Tên sinh viên (student_name), Tên môn học (course_name) và Điểm số (score) của họ.
select s.student_name, c.course_name, e.score
from enrollments e
join students s on e.student_id = s.student_id
join courses c on e.course_id = c.course_id;

-- 2. Lấy ra danh sách tên sinh viên và địa chỉ của những bạn đã đăng ký học môn "Co so du lieu".
select s.student_name, s.address
from enrollments e
join students s on e.student_id = s.student_id
join courses c on e.course_id = c.course_id
where c.course_name = 'Co so du lieu';

-- 3. Hiển thị tên môn học và điểm số của những môn có điểm số trên 8.0.
select c.course_name, e.score
from enrollments e
join courses c on e.course_id = c.course_id
where e.score > 8.0;

-- 4. Hiển thị danh sách các môn học có số tín chỉ (credits) là 3 và tên của sinh viên đang theo học môn đó
select c.course_name, s.student_name
from Enrollments e
join Courses c on e.course_id = c.course_id
join Students s on e.student_id = s.student_id
where c.credits = 3;

-- Câu 7 : truy vấn gom nhóm
-- 1. Thống kê số lượng sinh viên theo từng tỉnh/ thành phố (address) ( ví dụ : Ha Noi : 3, TPHCM:2,..)
select address, count(*) as total_students
from students
group by address;

-- 2. Tính số điểm trung bình (avg_ score) của tất cả các sinh viên trong hệ thống ( không cần gom nhóm, tính trung bình toàn bảng Enrollments) 
select avg (score) as avg_score
from enrollments;

-- 3. Tìm những Tỉnh/Thành phố (address) có từ 2 sinh viên trở lên đang cư trú.
select address, count(*) as total_students
from Students
group by address
having count(*) >= 2;

-- câu 8: truy vấn lồng
-- 1. Tìm thông tin những sinh viên (student_name, score) có điểm số cao nhất trong bảng Enrollments
select s.student_name, e.score
from enrollments e
join students s on e.student_id = s.student_id
where e.score = (select max(score) from enrollments);

-- 2. Lấy ra danh sách các sinh viên có điểm số trung bình các môn cao nhất
select s.student_name
from enrollments e
join Students s on e.student_id = s.student_id
group by e.student_id
having avg(e.score) >
       (select avg(score) from enrollments);
















