--I. Các thực thể chính (7 bảng – vượt yêu cầu tối thiểu 5 bảng)
-- Students – Sinh viên
-- Classes – Lớp học
-- Departments – Khoa
-- Courses – Môn học
-- Enrollments – Đăng ký môn học
-- Lecturers – Giảng viên

-- II. Phân tích quan hệ
-- 1 Khoa → nhiều Lớp
-- 1 Lớp → nhiều Sinh viên
-- 1 Khoa → nhiều Giảng viên
-- 1 Môn học → nhiều Sinh viên đăng ký
-- Sinh viên & Môn học → quan hệ N-N → cần bảng trung gian Enrollments

CREATE DATABASE Student_manager;

USE Student_manager;  

CREATE TABLE Departments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL
);

CREATE TABLE Classes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL,
    Departments_id INT,
    FOREIGN KEY (Departments_id) REFERENCES Departments(id) ON DELETE SET NULL
);

CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL
);

CREATE TABLE Students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL,
    email VARCHAR(255) NOT NULL,
    class_id INT,
    course_id INT,
    FOREIGN KEY (class_id) REFERENCES Classes(id) ON DELETE SET NULL,
    FOREIGN KEY (course_id) REFERENCES Courses(id) ON DELETE SET NULL
);

CREATE TABLE Lecturers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL,
    Departments_id INT,
    FOREIGN KEY (Departments_id) REFERENCES Departments(id)
);

CREATE TABLE Enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    score INT DEFAULT 0 CHECK (score >= 0 AND score <= 10),
    FOREIGN KEY (student_id) REFERENCES Students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(id) ON DELETE CASCADE
);

-- Departments
INSERT INTO Departments (name) VALUES
('Computer Science'),
('Business Administration'),
('Mechanical Engineering'),
('English Language');

-- Classes
INSERT INTO Classes (name, Departments_id) VALUES
('CS101', 1),
('CS102', 1),
('BA201', 2),
('ME301', 3),
('EL401', 4);

-- Courses
INSERT INTO Courses (name) VALUES
('Database Systems'),
('Web Development'),
('Marketing Principles'),
('Thermodynamics'),
('Academic English');

-- Students
INSERT INTO Students (name, emali, class_id, course_id) VALUES
('Nguyen Van An', 'an.nguyen@example.com', 1, 1),
('Tran Thi Bich', 'bich.tran@example.com', 2, 2),
('Le Minh Hoang', 'hoang.le@example.com', 3, 3),
('Pham Thu Ha', 'ha.pham@example.com', 4, 4),
('Vo Quoc Dat', 'dat.vo@example.com', 5, 5),
('Do Khanh Linh', 'linh.do@example.com', 1, 2),
('Bui Gia Huy', 'huy.bui@example.com', 2, 1);

-- Lecturers
INSERT INTO Lecturers (name, Departments_id) VALUES
('Dr. Nguyen Thanh', 1),
('Dr. Tran Mai', 2),
('Dr. Le Quang', 3),
('Dr. Pham Hoa', 4);

-- Enrollments
INSERT INTO Enrollments (student_id, course_id, score) VALUES
(1, 1, 8),
(2, 2, 9),
(3, 3, 7),
(4, 4, 6),
(5, 5, 10),
(6, 2, 8),
(7, 1, 9),
(1, 2, 7),
(2, 1, 8);

SELECT c.name, COUNT(s.id) AS So_sinh_vien
FROM classes c
LEFT JOIN students s
ON s.class_id = c.id
GROUP BY c.id, c.name;

SELECT AVG(e.score) diem_trung_binh, s.name
FROM enrollments e 
JOIN students s
ON s.id = e.student_id
GROUP BY s.name, s.id;

SELECT c.*
FROM students s
JOIN courses c
ON c.id = s.course_id
GROUP BY c.id
HAVING COUNT(s.id) > 1;

SELECT s.id, s.name, e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.id
WHERE e.score > 8;

-- sinh vien chua dang ky mon hoc nao
-- chon count course co student_id = 0
SELECT s.name
FROM students s
LEFT JOIN courses c
ON c.id = s.course_id
GROUP BY s.id, s.name
HAVING COUNT(s.id) = 0;

SELECT c.name, AVG(e.score) diem_trung_binh
FROM enrollments e
JOIN courses c
ON c.id = e.course_id
GROUP BY c.id
ORDER BY diem_trung_binh DESC
LIMIT 1;

SELECT s.name, e.score
FROM students s
JOIN enrollments e
ON e.student_id = s.id
WHERE e.score > (SELECT AVG(score)
FROM enrollments)

--chon khoa co nhieu sinh vien nhat
SELECT c.name, COUNT(s.id) So_sinh_vien
FROM courses c
JOIN students s
ON s.course_id = c.id
GROUP BY c.id
ORDER BY COUNT(s.id) DESC
LIMIT 1;
