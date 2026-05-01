create database EDU_PRO;
use EDU_PRO;

-- 1. Bảng teachers
create table teachers (
    id VARCHAR(5) primary key,
    full_name VARCHAR(100) not null,
    salary DECIMAL(10,2) not null
);

-- 2. Bảng courses
create table courses (
    id VARCHAR(5) primary key,
    course_name VARCHAR(100) not null unique,
    teacher_id VARCHAR(5),
    credits INT not null,
    tuition_fee DECIMAL(10,2) not null,
    foreign key (teacher_id) references teachers(id)
);

-- 3. Bảng students
create table students (
    id VARCHAR(5) primary key,
    full_name VARCHAR(100) not null,
    date_of_birth DATE not null,
    gender VARCHAR(10) check (gender in ('Nam', 'Nữ', 'Khác'))
);

-- 4. Bảng enrollments
create table enrollments (
    id INT auto_increment primary key,
    student_id VARCHAR(5) not null,
    course_id VARCHAR(5) not null,
    enroll_date DATE not null,
    score DECIMAL(4,2),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

-- Thêm dữ liệu cho bảng teachers (3 giảng viên)
insert into teachers (id, full_name, salary)
values 
('T01', 'Nguyễn Văn IT', 15000000.00),
('T02', 'Lê Thị Hạnh', 12000000.00),
('T03', 'Trần Minh Tâm', 13500000.00);
select * from teachers;

-- Thêm dữ liệu cho bảng courses (6 khóa học, 1 khóa chưa phân công)
insert into courses (id, course_name, teacher_id, credits, tuition_fee)
values 
('C01', 'Lập trình Java', 'T01', 3, 2500000.00),
('C02', 'Cấu trúc dữ liệu', 'T01', 3, 2000000.00),
('C03', 'Tiếng Anh chuyên ngành IT', 'T02', 2, 1500000.00),
('C04', 'Kỹ năng giao tiếp', 'T02', 2, 1200000.00),
('C05', 'Cơ sở dữ liệu', 'T03', 3, 2200000.00),
('C06', 'Phát triển bản thân', null, 1, 500000.00);
select * from courses;

-- Thêm dữ liệu cho bảng students (10 sinh viên)
insert into students (id, full_name, date_of_birth, gender)
values 
('S01', 'Lê Văn An', '2004-05-12', 'Nam'),
('S02', 'Nguyễn Thị Bình', '2004-08-20', 'Nữ'),
('S03', 'Trần Hữu Cường', '2004-02-15', 'Nam'),
('S04', 'Phạm Minh Đức', '2003-11-30', 'Nam'),
('S05', 'Hoàng Thu Thủy', '2004-01-10', 'Nữ'),
('S06', 'Đỗ Anh Tuấn', '2004-06-25', 'Nam'),
('S07', 'Vũ Tuyết Mai', '2004-09-05', 'Nữ'),
('S08', 'Ngô Quốc Bảo', '2003-12-18', 'Nam'),
('S09', 'Lý Gia Hân', '2004-03-22', 'Nữ'),
('S10', 'Bùi Xuân Hiếu', '2004-07-08', 'Nam');
select * from students;

-- Thêm dữ liệu cho bảng enrollments (15 lượt, 2 lượt chưa có điểm)
insert into enrollments (student_id, course_id, enroll_date, score)
values 
('S01', 'C01', '2025-01-05', 8.5),
('S02', 'C01', '2025-01-05', 7.0),
('S03', 'C02', '2025-01-06', 9.0), 
('S04', 'C02', '2025-01-06', 6.5),
('S05', 'C03', '2025-01-07', 8.0), 
('S06', 'C03', '2025-01-07', 7.5),
('S07', 'C04', '2025-01-08', 9.5), 
('S08', 'C04', '2025-01-08', 5.0),
('S09', 'C05', '2025-01-09', 8.0), 
('S10', 'C05', '2025-01-09', 8.5),
('S01', 'C02', '2025-01-10', 7.5), 
('S02', 'C03', '2025-01-10', 6.0),
('S03', 'C05', '2025-01-11', 9.0),
('S04', 'C06', '2025-01-12', null), 
('S05', 'C06', '2025-01-12', null);
select * from enrollments;

set SQL_SAFE_UPDATES = 0;

-- 3. Tăng lương 10% cho giảng viên có tên chứa 'IT'
update teachers
set salary = salary * 1.1
where full_name like '%IT%';
-- 1. Danh sách tất cả Khóa học kèm tên giảng viên (bao gồm cả khóa chưa có giảng viên)
select c.course_name, t.full_name as teacher_name
from courses c
left join teachers t on c.teacher_id = t.id;

-- 2. Tìm danh sách sinh viên sinh năm 2005
select * 
from students
where year(date_of_birth) = 2005;

-- 3. Bảng điểm môn "Lập trình Web" (Tên SV, Mã SV, Điểm thi) sắp xếp điểm giảm dần
select s.full_name, s.id as student_id, e.score
from students s
join enrollments e on s.id = e.student_id
join courses c on e.course_id = c.id
where c.course_name = N'Lập trình Web'
order by e.score desc;

-- 4. Báo cáo tổng hợp: Tên Sinh Viên, Tên Khóa Học, Tên Giảng Viên phụ trách
select s.full_name as student_name, c.course_name, t.full_name as teacher_name
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
left join teachers t on c.teacher_id = t.id;

