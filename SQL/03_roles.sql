-- Выполняет администратор сервера. MySQL выводит случайные пароли при создании.
CREATE ROLE 'attendance_admin', 'attendance_clerk', 'attendance_reader';
GRANT ALL PRIVILEGES ON attendance_lab.* TO 'attendance_admin';
GRANT SELECT ON attendance_lab.daily_register TO 'attendance_reader', 'attendance_clerk';
GRANT SELECT ON attendance_lab.employee TO 'attendance_clerk';
GRANT SELECT ON attendance_lab.workday TO 'attendance_clerk';
GRANT SELECT, INSERT, UPDATE ON attendance_lab.attendance TO 'attendance_clerk';
CREATE USER 'lab_admin'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
CREATE USER 'lab_clerk'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
CREATE USER 'lab_reader'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
GRANT 'attendance_admin' TO 'lab_admin'@'localhost';
GRANT 'attendance_clerk' TO 'lab_clerk'@'localhost';
GRANT 'attendance_reader' TO 'lab_reader'@'localhost';
SET DEFAULT ROLE ALL TO 'lab_admin'@'localhost', 'lab_clerk'@'localhost', 'lab_reader'@'localhost';
