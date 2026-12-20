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

INSERT INTO students (student_id, student_name, student_email) VALUES
    ('S101', 'Aysel Məmmədova', 'aysel@uni.edu'),
    ('S102', 'Tural Kərimov', 'tural@uni.edu'),
    ('S103', 'Leyla Hüseynova', 'leyla@uni.edu'),
    ('S104', 'Anar Quliyev', 'anar@uni.edu'),
    ('S105', 'Aytən Əliyeva', 'aytan@uni.edu'),
    ('S106', 'Rəşad Abbasov', 'rashad@uni.edu'),
    ('S107', 'Günel Səfərova', 'gunel@uni.edu'),
    ('S108', 'Kamran Vəliyev', 'kamran@uni.edu'),
    ('S109', 'Nərmin Cəfərova', 'narmin@uni.edu'),
    ('S110', 'Elvin Bağırov', 'elvin@uni.edu'),
    ('S111', 'Səbinə Rzayeva', 'sabina@uni.edu'),
    ('S112', 'Orxan Mustafayev', 'orxan@uni.edu'),
    ('S113', 'Zəhra İbrahimova', 'zahra@uni.edu'),
    ('S114', 'Arzu Nəsirova', 'arzu@uni.edu'),
    ('S115', 'Murad Həsənli', 'murad@uni.edu');

INSERT INTO student_phones (student_id, phone) VALUES
    ('S101', '050-111-2233'),
    ('S101', '055-444-5566'),
    ('S102', '070-222-3344'),
    ('S103', '051-333-4455'),
    ('S103', '077-666-7788'),
    ('S104', '050-234-5678'),
    ('S105', '055-345-6789'),
    ('S106', '070-456-7890'),
    ('S107', '051-567-8901'),
    ('S108', '077-678-9012'),
    ('S109', '050-789-0123'),
    ('S109', '099-890-1234'),
    ('S110', '055-901-2345'),
    ('S112', '070-123-4567'),
    ('S113', '051-234-5670'),
    ('S114', '077-345-6701'),
    ('S115', '050-456-7012');

INSERT INTO courses (course_code, course_title, credits, instructor_id) VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 1),
    ('CS150', 'Veb proqramlaşdırma', 3, 3),
    ('CS205', 'Verilənlər bazası', 3, 3),
    ('CS310', 'Alqoritmlər', 5, 1),
    ('MATH150', 'Riyazi analiz', 4, 6),
    ('MATH201', 'Xətti cəbr', 3, 2),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 4),
    ('ECON220', 'Makroiqtisadiyyat', 3, 4),
    ('PHYS101', 'Ümumi fizika', 4, 5),
    ('PHYS210', 'Kvant mexanikası', 5, 5);
