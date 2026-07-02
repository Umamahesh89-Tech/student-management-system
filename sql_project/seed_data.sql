-- Sample data for the Student Management System

INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'Computer Science'),
(2, 'Business Administration'),
(3, 'Electrical Engineering');

INSERT INTO instructors (instr_id, first_name, last_name, email, dept_id) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@school.edu', 1),
(2, 'Brian', 'Smith', 'brian.smith@school.edu', 2),
(3, 'Carol', 'Davis', 'carol.davis@school.edu', 3);

INSERT INTO students (student_id, first_name, last_name, email, date_of_birth, phone, admission_date, dept_id) VALUES
(101, 'Daniel', 'Brown', 'daniel.brown@school.edu', '2002-05-12', '555-1001', '2023-09-01', 1),
(102, 'Emma', 'Wilson', 'emma.wilson@school.edu', '2001-11-03', '555-1002', '2022-08-20', 2),
(103, 'Liam', 'Garcia', 'liam.garcia@school.edu', '2003-02-18', '555-1003', '2023-09-01', 1),
(104, 'Sophia', 'Martinez', 'sophia.martinez@school.edu', '2002-07-27', '555-1004', '2021-09-05', 3),
(105, 'Noah', 'Anderson', 'noah.anderson@school.edu', '2004-01-09', '555-1005', '2024-01-10', 2);

INSERT INTO courses (course_id, course_code, course_name, credits, instructor_id) VALUES
(201, 'CS101', 'Introduction to Programming', 3, 1),
(202, 'BUS201', 'Principles of Management', 3, 2),
(203, 'EE301', 'Circuit Analysis', 4, 3),
(204, 'CS201', 'Data Structures', 3, 1);

INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date, grade) VALUES
(301, 101, 201, '2023-09-05', 'A'),
(302, 101, 204, '2023-09-05', 'B'),
(303, 102, 202, '2022-08-25', 'A'),
(304, 103, 201, '2023-09-05', 'C'),
(305, 104, 203, '2021-09-10', 'B'),
(306, 105, 202, '2024-01-15', NULL);

INSERT INTO payments (payment_id, student_id, amount, payment_date, payment_method) VALUES
(401, 101, 2500.00, '2023-09-01', 'Bank Transfer'),
(402, 102, 3000.00, '2022-08-20', 'Card'),
(403, 103, 1800.00, '2023-09-01', 'Cash'),
(404, 104, 2200.00, '2021-09-05', 'Bank Transfer');
