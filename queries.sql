-- Q1: Bütün tələbələri ada görə sırala (A -> Z).
SELECT student_id, student_name, student_email
FROM students
ORDER BY student_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstər.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adı verilmiş hərflə (burada A) başlayan tələbələri tap (LIKE).
SELECT student_id, student_name
FROM students
WHERE student_name LIKE 'A%'
ORDER BY student_name;
