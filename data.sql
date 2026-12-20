TRUNCATE TABLE enrollments, courses, student_phones, students, instructors, departments
    RESTART IDENTITY CASCADE;

INSERT INTO departments (department_name, dept_building) VALUES
    ('Kompüter elmləri', 'A korpusu'),
    ('Riyaziyyat', 'C korpusu'),
    ('İqtisadiyyat', 'B korpusu'),
    ('Fizika', 'D korpusu');

INSERT INTO instructors (instructor_name, department_id) VALUES
    ('Rauf Həsənov', 1),
    ('Lalə Əliyeva', 2),
    ('Nicat İsmayılov', 1),
    ('Fərid Quliyev', 3),
    ('Səbinə Babayeva', 4),
    ('Elçin Rəhimov', 2);
