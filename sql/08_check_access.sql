-- PostgreSQL 16. Выполните в repair_demo от имени того же администратора,
-- который создал таблицы и роли. Проверка рассчитана на исходные тестовые данные.
BEGIN;

SET LOCAL ROLE tech_ivan;
-- Ожидается список {1,4,7,10}.
SELECT current_user AS engineer, array_agg(id ORDER BY id) AS visible_ids
FROM repair.ticket;

-- У своей заявки допустимо изменить описание: возвращается id 4.
UPDATE repair.ticket SET description = 'Проверка права на собственную заявку'
WHERE id = 4 RETURNING id;
-- Заявка 8 принадлежит другому инженеру: UPDATE 0.
UPDATE repair.ticket SET description = 'Проверка ограничения по строке'
WHERE id = 8 RETURNING id;

RESET ROLE;
SET LOCAL ROLE demo_employee;
-- Ожидается 10 строк в представлении; права читать основную таблицу нет.
SELECT count(*) AS visible_statuses FROM repair.ticket_status;
SELECT has_table_privilege(current_user, 'repair.ticket', 'SELECT') AS can_read_ticket;

RESET ROLE;
SET LOCAL ROLE demo_admin;
-- Администратору приложения доступны все 10 заявок.
SELECT count(*) AS visible_tickets FROM repair.ticket;

ROLLBACK;
