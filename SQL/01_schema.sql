-- MySQL 8.0.18+ (проверки CHECK включены).
CREATE DATABASE attendance_lab CHARACTER SET utf8mb4;
USE attendance_lab;
CREATE TABLE department (
    id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE employee (
    id INT PRIMARY KEY,
    department_id INT NOT NULL,
    personnel_no VARCHAR(16) NOT NULL UNIQUE,
    full_name VARCHAR(120) NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(id)
);
CREATE TABLE shift_type (
    id INT PRIMARY KEY,
    title VARCHAR(80) NOT NULL UNIQUE,
    starts TIME NOT NULL,
    ends TIME NOT NULL,
    CHECK (starts < ends)
);
CREATE TABLE workday (
    id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    work_date DATE NOT NULL,
    shift_id INT NOT NULL,
    UNIQUE (employee_id, work_date),
    FOREIGN KEY (employee_id) REFERENCES employee(id),
    FOREIGN KEY (shift_id) REFERENCES shift_type(id)
);
CREATE TABLE attendance (
    workday_id INT PRIMARY KEY,
    state VARCHAR(12) NOT NULL,
    arrival TIME,
    departure TIME,
    reason VARCHAR(120),
    FOREIGN KEY (workday_id) REFERENCES workday(id),
    CHECK (state IN ('явка','неявка')),
    CHECK ((state = 'явка' AND arrival IS NOT NULL AND reason IS NULL)
        OR (state = 'неявка' AND arrival IS NULL AND departure IS NULL AND reason IS NOT NULL AND LENGTH(TRIM(reason)) > 0)),
    CHECK (departure IS NULL OR departure >= arrival)
);
CREATE VIEW daily_register AS
SELECT w.work_date, e.personnel_no, e.full_name, d.title AS department,
       s.starts, s.ends, COALESCE(a.state, 'нет отметки') AS state,
       a.arrival, a.departure, a.reason
FROM workday w
JOIN employee e ON e.id = w.employee_id
JOIN department d ON d.id = e.department_id
JOIN shift_type s ON s.id = w.shift_id
LEFT JOIN attendance a ON a.workday_id = w.id;
