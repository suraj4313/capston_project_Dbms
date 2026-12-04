
SELECT current_database();

CREATE TABLE department (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    hod_name VARCHAR(100),
    office_location VARCHAR(100)
);

SELECT * FROM department;

CREATE TABLE student (
    student_id SERIAL PRIMARY KEY,
    roll_number VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    admission_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES department(department_id)
);

SELECT * FROM student;

CREATE TABLE faculty (
    faculty_id SERIAL PRIMARY KEY,
    faculty_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    designation VARCHAR(50),
    department_id INT REFERENCES department(department_id)
);

SELECT * FROM faculty;

CREATE TABLE course (
    course_id SERIAL PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(100) NOT NULL,
    credits INT CHECK (credits > 0),
    department_id INT REFERENCES department(department_id),
    faculty_id INT REFERENCES faculty(faculty_id)
);

SELECT * FROM course;

CREATE TABLE semester (
    semester_id SERIAL PRIMARY KEY,
    semester_number INT NOT NULL UNIQUE,
    academic_year VARCHAR(20) NOT NULL,
    start_date DATE,
    end_date DATE,
    CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date)
);
SELECT * FROM semester;

CREATE TABLE enrollment (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES student(student_id),
    course_id INT NOT NULL REFERENCES course(course_id),
    semester_id INT NOT NULL REFERENCES semester(semester_id),
    enrollment_date DATE DEFAULT CURRENT_DATE,
    UNIQUE (student_id, course_id, semester_id)
);

SELECT * FROM enrollment;

CREATE TABLE marks (
    marks_id SERIAL PRIMARY KEY,
    enrollment_id INT NOT NULL REFERENCES enrollment(enrollment_id),
    internal_marks DECIMAL(5,2) DEFAULT 0,
    external_marks DECIMAL(5,2) DEFAULT 0,
    total_marks DECIMAL(5,2)
        GENERATED ALWAYS AS (internal_marks + external_marks) STORED,
    max_marks DECIMAL(5,2) DEFAULT 100,
    exam_date DATE,
    CHECK (internal_marks >= 0),
    CHECK (external_marks >= 0),
    CHECK (max_marks > 0),
    CHECK (internal_marks + external_marks <= max_marks)
);


SELECT * FROM marks;

CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    enrollment_id INT NOT NULL REFERENCES enrollment(enrollment_id),
    attendance_date DATE NOT NULL,
    status VARCHAR(10) NOT NULL
        CHECK (status IN ('Present', 'Absent', 'Late')),
    UNIQUE (enrollment_id, attendance_date)
);
SELECT * FROM attendance;



BEGIN;

-- 1. Clear old sample records and reset IDs
TRUNCATE TABLE
    attendance,
    marks,
    enrollment,
    course,
    faculty,
    student,
    semester,
    department
RESTART IDENTITY CASCADE;


-- 2. DEPARTMENT
INSERT INTO department
(department_name, hod_name, office_location)
VALUES
('Computer Science', 'Dr. Sharma', 'Block A'),
('Information Technology', 'Dr. Mehta', 'Block B'),
('Data Science', 'Dr. Verma', 'Block C'),
('Artificial Intelligence', 'Dr. Gupta', 'Block D');


-- 3. STUDENT
INSERT INTO student
(roll_number, first_name, last_name, gender,
 date_of_birth, email, phone, department_id)
VALUES
('CS001', 'Aarav', 'Sharma', 'Male', '2005-02-12', 'aarav@gmail.com', '9876543210', 1),
('CS002', 'Priya', 'Singh', 'Female', '2005-05-20', 'priya@gmail.com', '9876543211', 1),
('IT001', 'Rahul', 'Verma', 'Male', '2004-08-15', 'rahul@gmail.com', '9876543212', 2),
('IT002', 'Ananya', 'Gupta', 'Female', '2005-01-10', 'ananya@gmail.com', '9876543213', 2),
('DS001', 'Riya', 'Kumar', 'Female', '2005-03-18', 'riya@gmail.com', '9876543214', 3),
('DS002', 'Karan', 'Malik', 'Male', '2004-11-22', 'karan@gmail.com', '9876543215', 3),
('AI001', 'Sneha', 'Patel', 'Female', '2005-06-14', 'sneha@gmail.com', '9876543216', 4),
('AI002', 'Aditya', 'Rao', 'Male', '2004-09-09', 'aditya@gmail.com', '9876543217', 4),
('CS003', 'Neha', 'Yadav', 'Female', '2005-04-25', 'neha@gmail.com', '9876543218', 1),
('DS003', 'Vikram', 'Das', 'Male', '2005-07-30', 'vikram@gmail.com', '9876543219', 3);


-- 4. FACULTY
INSERT INTO faculty
(faculty_name, email, phone, designation, department_id)
VALUES
('Dr. Amit Sharma', 'amit@college.edu', '9811111111', 'Professor', 1),
('Dr. Neha Mehta', 'neha@college.edu', '9822222222', 'Associate Professor', 2),
('Dr. Raj Verma', 'raj@college.edu', '9833333333', 'Professor', 3),
('Dr. Pooja Gupta', 'pooja@college.edu', '9844444444', 'Assistant Professor', 4),
('Mr. Mohit Kumar', 'mohit@college.edu', '9855555555', 'Assistant Professor', 1);


-- 5. COURSE
INSERT INTO course
(course_code, course_name, credits, department_id, faculty_id)
VALUES
('CS101', 'Database Management Systems', 4, 1, 1),
('CS102', 'Data Structures', 4, 1, 5),
('IT101', 'Web Development', 3, 2, 2),
('DS101', 'Data Analytics', 4, 3, 3),
('DS102', 'Python Programming', 3, 3, 3),
('AI101', 'Artificial Intelligence', 4, 4, 4);


-- 6. SEMESTER
INSERT INTO semester
(semester_number, academic_year, start_date, end_date)
VALUES
(1, '2026-2027', '2026-07-01', '2026-11-30'),
(2, '2026-2027', '2026-12-01', '2027-04-30');


-- 7. ENROLLMENT
INSERT INTO enrollment
(student_id, course_id, semester_id)
VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 1),
(4, 3, 1),
(5, 4, 1),
(6, 5, 1),
(7, 6, 1),
(8, 6, 1),
(9, 1, 1),
(10, 4, 1);


-- 8. MARKS
INSERT INTO marks
(enrollment_id, internal_marks, external_marks, max_marks, exam_date)
VALUES
(1, 25, 65, 100, '2026-11-20'),
(2, 22, 60, 100, '2026-11-20'),
(3, 20, 55, 100, '2026-11-20'),
(4, 28, 62, 100, '2026-11-20'),
(5, 27, 68, 100, '2026-11-20'),
(6, 24, 58, 100, '2026-11-20'),
(7, 29, 65, 100, '2026-11-20'),
(8, 18, 40, 100, '2026-11-20'),
(9, 26, 70, 100, '2026-11-20'),
(10, 21, 57, 100, '2026-11-20');


-- 9. ATTENDANCE
INSERT INTO attendance
(enrollment_id, attendance_date, status)
VALUES
(1, '2026-11-01', 'Present'),
(1, '2026-11-02', 'Present'),
(1, '2026-11-03', 'Absent'),

(2, '2026-11-01', 'Present'),
(2, '2026-11-02', 'Present'),
(2, '2026-11-03', 'Present'),

(3, '2026-11-01', 'Absent'),
(3, '2026-11-02', 'Present'),
(3, '2026-11-03', 'Present'),

(4, '2026-11-01', 'Present'),
(4, '2026-11-02', 'Present'),
(4, '2026-11-03', 'Present'),

(5, '2026-11-01', 'Present'),
(5, '2026-11-02', 'Absent'),
(5, '2026-11-03', 'Present'),

(6, '2026-11-01', 'Present'),
(6, '2026-11-02', 'Present'),
(6, '2026-11-03', 'Absent'),

(7, '2026-11-01', 'Present'),
(7, '2026-11-02', 'Present'),
(7, '2026-11-03', 'Present'),

(8, '2026-11-01', 'Absent'),
(8, '2026-11-02', 'Present'),
(8, '2026-11-03', 'Absent'),

(9, '2026-11-01', 'Present'),
(9, '2026-11-02', 'Present'),
(9, '2026-11-03', 'Present'),

(10, '2026-11-01', 'Present'),
(10, '2026-11-02', 'Absent'),
(10, '2026-11-03', 'Present');

COMMIT;

SELECT 'Department' AS table_name, COUNT(*) AS total FROM department
UNION ALL
SELECT 'Student', COUNT(*) FROM student
UNION ALL
SELECT 'Faculty', COUNT(*) FROM faculty
UNION ALL
SELECT 'Course', COUNT(*) FROM course
UNION ALL
SELECT 'Semester', COUNT(*) FROM semester
UNION ALL
SELECT 'Enrollment', COUNT(*) FROM enrollment
UNION ALL
SELECT 'Marks', COUNT(*) FROM marks
UNION ALL
SELECT 'Attendance', COUNT(*) FROM attendance;

SELECT * FROM student;
SELECT
    roll_number,
    first_name,
    last_name,
    email
FROM student;

SELECT
    s.student_id,
    s.roll_number,
    s.first_name,
    s.last_name,
    d.department_name
FROM student s
INNER JOIN department d
ON s.department_id = d.department_id;

SELECT
    s.roll_number,
    s.first_name,
    m.internal_marks,
    m.external_marks,
    m.total_marks
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN marks m
ON e.enrollment_id = m.enrollment_id;

SELECT
    s.roll_number,
    s.first_name,
    m.total_marks,
    m.max_marks,
    ROUND(
        (m.total_marks / m.max_marks) * 100, 2
    ) AS percentage,
    CASE
        WHEN (m.total_marks / m.max_marks) * 100 >= 90 THEN 'A+'
        WHEN (m.total_marks / m.max_marks) * 100 >= 80 THEN 'A'
        WHEN (m.total_marks / m.max_marks) * 100 >= 70 THEN 'B'
        WHEN (m.total_marks / m.max_marks) * 100 >= 60 THEN 'C'
        WHEN (m.total_marks / m.max_marks) * 100 >= 40 THEN 'D'
        ELSE 'F'
    END AS grade
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN marks m
ON e.enrollment_id = m.enrollment_id;

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students,
    ROUND(AVG(m.total_marks), 2) AS average_marks
FROM department d
JOIN student s
ON d.department_id = s.department_id
JOIN enrollment e
ON s.student_id = e.student_id
JOIN marks m
ON e.enrollment_id = m.enrollment_id
GROUP BY d.department_name
ORDER BY average_marks DESC;

SELECT
    s.roll_number,
    s.first_name,
    COUNT(a.attendance_id) AS total_classes,
    SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END)
        AS present_classes,
    ROUND(
        SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(a.attendance_id), 2
    ) AS attendance_percentage
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN attendance a
ON e.enrollment_id = a.enrollment_id
GROUP BY s.student_id, s.roll_number, s.first_name
ORDER BY attendance_percentage DESC;

SELECT first_name, last_name, roll_number
FROM student;

SELECT
    s.roll_number,
    s.first_name,
    m.total_marks,
    m.max_marks
FROM student s
JOIN enrollment e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id
ORDER BY m.total_marks DESC
LIMIT 5;

SELECT
    s.roll_number,
    s.first_name,
    m.total_marks
FROM student s
JOIN enrollment e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id
WHERE m.total_marks > (
    SELECT AVG(total_marks)
    FROM marks
);

CREATE OR REPLACE VIEW student_performance_view AS
SELECT
    s.student_id,
    s.roll_number,
    s.first_name,
    s.last_name,
    d.department_name,
    m.internal_marks,
    m.external_marks,
    m.total_marks,
    m.max_marks,
    ROUND(
        (m.total_marks::NUMERIC / NULLIF(m.max_marks, 0)) * 100, 2
    ) AS percentage
FROM student s
JOIN department d
    ON s.department_id = d.department_id
JOIN enrollment e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id;

SELECT * FROM student_performance_view;

CREATE OR REPLACE FUNCTION calculate_percentage(
    obtained_marks NUMERIC,
    maximum_marks NUMERIC
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
    IF maximum_marks IS NULL OR maximum_marks <= 0 THEN
        RETURN NULL;
    END IF;

    RETURN ROUND(
        (obtained_marks / maximum_marks) * 100, 2
    );
END;
$$;
SELECT calculate_percentage(450, 500);
SELECT
    roll_number,
    first_name,
    total_marks,
    max_marks,
    calculate_percentage(total_marks, max_marks) AS percentage
FROM student_performance_view;

CREATE OR REPLACE PROCEDURE display_student_performance()
LANGUAGE plpgsql
AS $$
DECLARE
    student_count INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO student_count
    FROM student;

    RAISE NOTICE 'Total Students: %', student_count;
END;
$$;

CALL display_student_performance();

CREATE TABLE IF NOT EXISTS student_audit (
    audit_id SERIAL PRIMARY KEY,
    student_id INTEGER,
    action_type VARCHAR(20),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION log_student_changes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO student_audit (
        student_id,
        action_type
    )
    VALUES (
        NEW.student_id,
        TG_OP
    );

    RETURN NEW;
END;
$$;

CREATE TRIGGER student_changes_trigger
AFTER INSERT OR UPDATE
ON student
FOR EACH ROW
EXECUTE FUNCTION log_student_changes();

UPDATE student
SET email = 'student_test@example.com'
WHERE student_id = 1;

SELECT * FROM student_audit;

BEGIN;

UPDATE student
SET email = 'saved_student@example.com'
WHERE student_id = 1;

COMMIT;

BEGIN;

UPDATE student
SET email = 'temporary_student@example.com'
WHERE student_id = 1;

ROLLBACK;
SELECT student_id, first_name, email
FROM student
WHERE student_id = 1;

CREATE INDEX idx_student_roll_number
ON student(roll_number);


SELECT *
FROM student
WHERE roll_number = '101';

SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'student';

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM department d
JOIN student s
    ON d.department_id = s.department_id
GROUP BY d.department_name;

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM department d
JOIN student s
    ON d.department_id = s.department_id
GROUP BY d.department_name
HAVING COUNT(s.student_id) > 2

SELECT student_id
FROM student
WHERE department_id = 1

UNION

SELECT student_id
FROM student
WHERE department_id = 2;

SELECT student_id
FROM student
WHERE department_id = 1

INTERSECT

SELECT student_id
FROM student
WHERE student_id <= 5;

SELECT student_id
FROM student
WHERE department_id = 1

EXCEPT

SELECT student_id
FROM student
WHERE student_id <= 5;

SELECT
    s.roll_number,
    s.first_name,
    m.total_marks,
    RANK() OVER (
        ORDER BY m.total_marks DESC
    ) AS student_rank
FROM student s
JOIN enrollment e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id;

SELECT
    s.roll_number,
    s.first_name,
    m.total_marks,
    ROW_NUMBER() OVER (
        ORDER BY m.total_marks DESC
    ) AS row_number
FROM student s
JOIN enrollment e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id;
SELECT
    s.roll_number,
    s.first_name,
    m.total_marks,
    ROUND(
        AVG(m.total_marks) OVER (), 2
    ) AS overall_average
FROM student s
JOIN enrollment e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id;

SELECT
    d.department_name,
    MAX(m.total_marks) AS highest_marks
FROM department d
JOIN student s
    ON d.department_id = s.department_id
JOIN enrollment e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id
GROUP BY d.department_name;

SELECT
    d.department_name,
    MIN(m.total_marks) AS lowest_marks
FROM department d
JOIN student s
    ON d.department_id = s.department_id
JOIN enrollment e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id
GROUP BY d.department_name;

SELECT
    roll_number,
    first_name,
    percentage
FROM student_performance_view
WHERE percentage > 80
ORDER BY percentage DESC;

SELECT COUNT(*) AS total_students
FROM student;

SELECT * FROM department;

SELECT * FROM student_performance_view;

SELECT * FROM student_audit;

SELECT routine_name, routine_type
FROM information_schema.routines
WHERE routine_schema = 'public'
ORDER BY routine_name;
