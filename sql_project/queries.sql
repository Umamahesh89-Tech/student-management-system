-- Example queries for the Student Management System

-- 1. List all students with their departments
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    s.email,
    d.dept_name
FROM students s
LEFT JOIN departments d ON s.dept_id = d.dept_id
ORDER BY s.student_id;

-- 2. Show courses and their instructors
SELECT
    c.course_code,
    c.course_name,
    c.credits,
    i.first_name,
    i.last_name
FROM courses c
LEFT JOIN instructors i ON c.instructor_id = i.instr_id
ORDER BY c.course_code;

-- 3. Show enrollment summary for each student
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    COUNT(e.course_id) AS enrolled_courses
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY s.student_id;

-- 4. Show course roster with grades
SELECT
    c.course_code,
    c.course_name,
    s.first_name,
    s.last_name,
    e.grade
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
JOIN students s ON e.student_id = s.student_id
ORDER BY c.course_code, s.last_name;

-- 5. Show total payments made by each student
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    COALESCE(SUM(p.amount), 0) AS total_paid
FROM students s
LEFT JOIN payments p ON s.student_id = p.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY s.student_id;
