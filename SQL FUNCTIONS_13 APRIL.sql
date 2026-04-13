CREATE DATABASE student_db;
USE student_db;
CREATE TABLE Student_performance(
student_id INT PRIMARY KEY,
name VARCHAR(50),
course VARCHAR(50),
score INT,
attendance INT,
mentor VARCHAR(50),
join_date DATE,
city VARCHAR(50)
);
INSERT INTO Student_Performance
(student_id,name,course,score,attendance,mentor,join_date,city)
VALUES
(101,'Aarav Mehta','Data Science',88,92,'Dr.Sharma','2023-06-12','Mumbai'),
(102,'Riya Singh','Data Science',76,85,'Dr.Sharma','2023-07-01','Delhi'),
(103,'Kabir Khanna','Python',91,96,'Ms.Nair','2023-06-20','Mumbai'),
(104,'Tanvi Patel','SQL',84,89,'Ms.Iyer','2023-05-30','Bengaluru'),
(105,'Ayesha Khan','Python',67,81,'Ms.Nair','2023-07-10','Hyderabad'),
(106,'Dev Sharma','SQL',73,38,'Mr.Iyer','2023-05-28','Pune'),
(107,'Arjun Verma','Tableau',95,98,'Ms.Kapoor','2023-06-15','Delhi'),
(108,'Meera Pillai','Tablaeu',82,87,'Ms.Kapoor','2023-06-18','Kochi'),
(109,'Nikhil Rao','Data Science',79,82,'Dr.Sharma','2023-07-05','Chennai'),
(110,'Priya Desai','SQL',92,94,'Mr.Iyer','2023-05-27','Bengaluru'),
(111,'Siddharth Jain','Python',85,90,'Ms.Nair','2023-07-02','Mumabi'),
(112,'Sneha Kulkarni','Tablaeu',74,83,'Ms.Kapoor','2023-06-10','Pune'),
(113,'Rohan Gupta','SQL',89,91,'Mr.Iyer','2023-05-25','Delhi'),
(114,'Ishita Joshi','Data Science',93,97,'Dr.Sharma','2023-06-25','Bengaluru'),
(115,'Yuvraj Rao','Python',71,84,'Ms.Nair','2023-07-12','Hyderabas');
SELECT
Student_id,
name,
course,
score,
RANK() OVER(ORDER BY score DESC) AS
student_rank
FROM Student_Performance;
SELECT
student_id,
name,
score,
LAG(score) OVER (ORDER BY score DESC)
AS previous_score
FROM Student_Performance;
SELECT
UPPER(name) AS student_name,
join_date,
MONTHNAME(join_date) AS join_month
FROM Student_Performance;
SELECT
name,
attendance,
LEAD(attendance) OVER(ORDER BY
attendance ASC) AS next_attendance
FROM Student_Performance;
SELECT
student_id,
name,
score,
NTILE(4) OVER(ORDER BY score DESC) AS performance_group
FROM Student_Performance;
SELECT
student_id,
name,
course,
attendance,
ROW_NUMBER() OVER(
PARTITION BY course
ORDER BY attendance DESC) AS row_num
FROM Student_Performance;
SELECT
name,
DATE_FORMAT(join_date,'%M %Y') AS formatted_date
FROM Student_Performance;
SELECT
name,
CASE
WHEN city='MUMBAI' THEN 'MUM' ELSE city
END AS city
FROM Student_Performance;
SELECT
name,
course,
score,
FIRST_VALUE(score) OVER(
PARTITION BY course
ORDER BY score DESC
) AS highest_score_in_coourse
FROM Student_Performance;
