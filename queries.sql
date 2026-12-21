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

-- Q6: Hər kursdakı tələbələrin sayını göstər, 0 tələbəsi olan kurslar da daxil (LEFT JOIN + GROUP BY).
SELECT c.course_code, c.course_title, COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
ORDER BY student_count DESC, c.course_code;

-- Q7: Hər kursun orta qiymətini göstər, yalnız ən azı 3 tələbəsi olan kurslar üçün (HAVING).
SELECT c.course_code, c.course_title, COUNT(DISTINCT e.student_id) AS student_count, ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tap.
SELECT s.student_id, s.student_name, COUNT(*) AS course_count
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.student_name;

-- Q9: Orta qiyməti bütün qiymətlərin orta qiymətindən yüksək olan tələbələri tap (alt sorğu).
SELECT s.student_id, s.student_name, ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.student_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstər.
SELECT s.student_id, s.student_name, SUM(c.credits) AS total_credits
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_code = e.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_name
ORDER BY total_credits DESC, s.student_name;

-- Q11: UPDATE: qiymət səhv daxil edilib, S108 tələbəsinin PHYS101 kursundakı qiymətini 55-dən 65-ə dəyiş.
UPDATE enrollments
SET grade = 65.00
WHERE student_id = 'S108' AND course_code = 'PHYS101' AND semester = 'Payız 2026'
RETURNING student_id, course_code, semester, grade;

-- Q12: DELETE: S112 tələbəsi CS205 kursundan (Yaz 2026) çıxır, həmin bir qeydiyyatı sil.
DELETE FROM enrollments
WHERE student_id = 'S112' AND course_code = 'CS205' AND semester = 'Yaz 2026'
RETURNING student_id, course_code, semester, grade;
