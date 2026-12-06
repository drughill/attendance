-- 1. Очередь незакрытых заявок с инвентарным номером и ответственным.
SELECT t.id, d.asset_tag, e.full_name, t.status
FROM repair.ticket AS t
JOIN repair.device AS d ON d.id = t.device_id
JOIN repair.engineer AS e ON e.login = t.owner_login
WHERE t.status <> 'Закрыта'
ORDER BY t.created_at, t.id;

-- 2. Самый частый тип поломки. При равенстве выводятся все лидеры.
WITH counts AS (
    SELECT f.title, COUNT(*) AS total
    FROM repair.ticket AS t JOIN repair.fault AS f ON f.id = t.fault_id
    GROUP BY f.id, f.title
)
SELECT title, total FROM counts
WHERE total = (SELECT MAX(total) FROM counts)
ORDER BY title;

-- 3. Среднее время ремонта в часах, только по закрытым заявкам.
SELECT COUNT(*) AS closed_count,
       ROUND(AVG(EXTRACT(EPOCH FROM (closed_at - created_at))) / 3600, 2) AS avg_hours
FROM repair.ticket WHERE status = 'Закрыта';
