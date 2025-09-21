CREATE TABLE Students(
stu_id serial PRIMARY KEY,
name VARCHAR,
age INT,
city VARCHAR
);

select * from Students

INSERT INTO Students(name, age, city) 
VALUES('Komal', 22, 'Nagpur'),
('naman', 21, 'madurai'),
('khushi', 20, 'Pune'),
('Anumal', 23, 'Mumbai'),
('Sneha', 22, 'Chennai'),
('Yash', 24, 'Hyderabad'),
('Shardha', 21, 'Bhopal'),
('Pankil', 22, 'Kolkata'),
('Kunika', 20, 'Jaipur'),
('Rudransh', 23, 'Lucknow');

select * from Students

CREATE TABLE Courses (
course_id int PRIMARY KEY,
name VARCHAR,
duration_months INT,
fees int
);

select * from courses

INSERT INTO Courses(course_id, name, duration_months, fees)
VALUES(101, 'Python Programming', 3, 5000),
(102, 'Cloud Computing', 4, 7000),
(103, 'SQL Basics', 4, 7500),
(104, 'Web Development', 6, 15000),
(105, 'Machine Learning', 6, 18000),
(106, 'Data Science', 5, 12000),
(107, 'Java Programming', 6, 20000),
(108, 'AI Fundamentals', 6, 22000),
(109, 'Cyber Security', 5, 14000),
(110, 'Data Analytics', 6, 16000);

select * from courses

CREATE TABLE Enrollments(
enrollment_id serial PRIMARY KEY,
stu_id INT,
course_id INT,
enrollment_date DATE,
FOREIGN KEY (stu_id) REFERENCES Students(stu_id),
FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

select * from enrollments
 
INSERT INTO Enrollments(stu_id, course_id, enrollment_date)
VALUES(1, 101, '2025-01-10'),
(2, 102, '2025-01-15'),
(3, 103, '2025-02-01'),
(4, 104, '2025-02-10'),
(5, 105, '2025-02-20'),
(6, 106, '2025-03-05'),
(7, 107, '2025-03-10'),
(8, 108, '2025-03-15'),
(9, 109, '2025-04-01'),
(10, 110, '2025-04-05');

select * from enrollments