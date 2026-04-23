create database course_management;
use course_management;

create table courses (
	course_id int primary key,
    title varchar(255),
    price decimal(12,2),
    instructor_id int
);

INSERT INTO Courses VALUES
(1, 'SQL Cơ Bản', 1000000, 5),
(2, 'SQL Nâng Cao', 1500000, 5),
(3, 'SQL Master', 2000000, 5),

(4, 'Python Cơ Bản', 1000000, 2),
(5, 'Python Nâng Cao', 1800000, 2),

(6, 'Java Core', 1500000, 3),
(7, 'Java Spring', 2500000, 3),

(8, 'Data Analysis', 2000000, 4),
(9, 'Machine Learning', 3000000, 4),

(10, 'Excel Cho Dân Văn Phòng', 500000, 6);

-- Bản chất của toản tử = khi kết hợp với subquery sẽ chỉ trả về một giá trị nên khi ông A có nhiều khóa học dẫn đến làm sập hệ thống
-- Vì vậy phải thay toán tử = thành IN

select title, price
from Courses
where price in (select price from Courses where instructor_id = 5);