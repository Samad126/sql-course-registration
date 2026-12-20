DROP TABLE IF EXISTS enrollments CASCADE;
DROP TABLE IF EXISTS courses CASCADE;
DROP TABLE IF EXISTS student_phones CASCADE;
DROP TABLE IF EXISTS students CASCADE;
DROP TABLE IF EXISTS instructors CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id   SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    dept_building   VARCHAR(100) NOT NULL
);

CREATE TABLE instructors (
    instructor_id   SERIAL PRIMARY KEY,
    instructor_name VARCHAR(100) NOT NULL,
    department_id   INT NOT NULL,
    CONSTRAINT fk_instructors_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id)
);

CREATE TABLE students (
    student_id    VARCHAR(10) PRIMARY KEY,
    student_name  VARCHAR(100) NOT NULL,
    student_email VARCHAR(255) NOT NULL,
    CONSTRAINT uq_students_email UNIQUE (student_email)
);

CREATE TABLE student_phones (
    student_id VARCHAR(10) NOT NULL,
    phone      VARCHAR(20) NOT NULL,
    CONSTRAINT pk_student_phones PRIMARY KEY (student_id, phone),
    CONSTRAINT fk_student_phones_student
        FOREIGN KEY (student_id) REFERENCES students (student_id) ON DELETE CASCADE
);
