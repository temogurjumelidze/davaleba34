-- დავალება 1
CREATE DATABASE normalization_db;
USE normalization_db;

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50) UNIQUE
);

CREATE TABLE Enrollments (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES (1, 'ანა'), (2, 'გიორგი'), (3, 'მარიამ');
INSERT INTO Courses VALUES (1, 'Math'), (2, 'Physics'), (3, 'Chemistry');
INSERT INTO Enrollments VALUES (1,1), (1,2), (1,3), (2,1), (3,2), (3,3);

SELECT s.student_name, c.course_name FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- დავალება 2

CREATE TABLE Colors (color_name VARCHAR(30));
CREATE TABLE Shapes (shape_name VARCHAR(30));

INSERT INTO Colors VALUES ('წითელი'), ('ლურჯი');
INSERT INTO Shapes VALUES ('წრე'), ('კვადრატი');

CREATE TABLE ColorShapePairs AS
SELECT c.color_name, s.shape_name FROM Colors c
CROSS JOIN Shapes s;

SELECT * FROM ColorShapePairs;

-- დავალება 3 

-- -- პირველი ნორმალური ფორმა (1NF) - მონაცემთა ბაზის ცხრილში ყველა სვეტი 
-- უნდა შეიცავდეს მხოლოდ ერთი მნიშვნელობის ტიპის მონაცემებს და არ 
-- უნდა ჰქონდეს განმეორებადი ჯგუფები. 
-- -- მეორე ნორმალური ფორმა (2NF) - მონაცემთა ბაზის ცხრილში ყველა სვეტი
-- უნდა იყოს დამოკიდებული მხოლოდ პრაიმარული გასაღების სრულად და არა ნაწილობრივ.
-- -- მესამე ნორმალური ფორმა (3NF) - მონაცემთა ბაზის ცხრილში ყველა სვეტი უნდა იყოს 
-- დამოკიდებული მხოლოდ პრაიმარული გასაღების სრულად და არა ტრანზიტიულად.
-- -- ნორმალიზების აუცილებლობა მდგომარეობს იმაში, რომ ის ხელს უწყობს მონაცემთა 
-- ბაზის სტრუქტურის ოპტიმიზაციას, ამცირებს მონაცემთა გამეორებას და უზრუნველყოფს 
-- მონაცემთა მთლიანობას. ნორმალიზაცია ასევე ხელს უწყობს მონაცემთა ბაზის ეფექტურობას 
-- და გამარტივებას, რაც საშუალებას აძლევს უფრო სწრაფად და მარტივად განახორციელოთ
-- მონაცემთა ბაზის ოპერაციები.


