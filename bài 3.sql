create database dormant_students_db;
use dormant_students_db;

create table students (
    id int primary key auto_increment,
    fullname varchar(100),
    email varchar(100)
);

create table payments (
    id int primary key auto_increment,
    student_id int,
    amount int,
    payment_date date,
    foreign key (student_id) references students(id)
);
insert into students (fullname, email) values
('nguyen van a', 'a@gmail.com'),
('tran thi b', 'b@gmail.com'),
('le van c', 'c@gmail.com'),
('pham thi d', 'd@gmail.com'),
('hoang van e', 'e@gmail.com'),
('vu thi f', 'f@gmail.com'),
('do van g', 'g@gmail.com'),
('bui thi h', 'h@gmail.com'),
('dang van i', 'i@gmail.com'),
('ngo thi k', 'k@gmail.com');
insert into payments (student_id, amount, payment_date) values
(1, 500000, '2024-03-10'),
(2, 700000, '2024-06-15'),
(3, 400000, '2023-05-20'),
(4, 800000, '2022-09-10'),
(5, 300000, '2023-01-01'),
(5, 900000, '2024-11-11'),
(null, 100000, '2024-02-02');
-- dùng not exists để kiểm tra "không tồn tại giao dịch trong năm 2024"
-- đây là correlated subquery vì p.student_id phụ thuộc vào s.id
-- cơ chế short-circuit: chỉ cần tìm thấy 1 record là dừng ngay → tối ưu hiệu năng
select s.id, s.email from students s where not exists ( select 1 from payments p where p.student_id = s.id and year(p.payment_date) = 2024 );