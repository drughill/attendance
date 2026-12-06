USE attendance_lab;
-- 1. Табель отдела на выбранный день, включая пропущенные отметки.
SELECT personnel_no, full_name, state, arrival, departure
FROM daily_register WHERE work_date = '2026-05-27'
AND department = 'Отдел технической поддержки' ORDER BY personnel_no;

-- 2. Факты опоздания относительно начала индивидуальной смены.
SELECT work_date, full_name, starts, arrival,
       TIME_TO_SEC(TIMEDIFF(arrival, starts)) DIV 60 AS late_minutes
FROM daily_register WHERE arrival > starts ORDER BY work_date, personnel_no;

-- 3. Сверка табеля за период. Незаполненные смены учитываются отдельно.
SELECT COUNT(*) AS planned, SUM(state='явка') AS present,
       SUM(state='неявка') AS absent, SUM(state='нет отметки') AS missing
FROM daily_register WHERE work_date BETWEEN '2026-05-25' AND '2026-05-27';

-- 4. Исключения для проверки табельщиком: нет отметки либо не указан уход.
SELECT work_date, full_name,
       CASE WHEN state='нет отметки' THEN 'Нет отметки' ELSE 'Не указан уход' END AS issue
FROM daily_register WHERE state='нет отметки' OR (state='явка' AND departure IS NULL)
ORDER BY work_date, personnel_no;
