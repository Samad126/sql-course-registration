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

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstər (JOIN).
SELECT s.student_name, c.course_title, e.semester, e.grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_code = e.course_code
ORDER BY s.student_name, e.semester, c.course_title;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstər.
SELECT c.course_code, c.course_title, i.instructor_name, d.department_name
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.department_id = i.department_id
ORDER BY d.department_name, c.course_code;
