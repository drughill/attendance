-- Роли создаются один раз администратором в отдельном учебном кластере.
BEGIN;
CREATE ROLE repair_admin;
CREATE ROLE repair_engineer;
CREATE ROLE repair_employee;
CREATE ROLE tech_ivan LOGIN IN ROLE repair_engineer;
CREATE ROLE tech_olga LOGIN IN ROLE repair_engineer;
CREATE ROLE tech_roman LOGIN IN ROLE repair_engineer;
CREATE ROLE demo_employee LOGIN IN ROLE repair_employee;
CREATE ROLE demo_admin LOGIN IN ROLE repair_admin;
GRANT ALL ON SCHEMA repair TO repair_admin;
GRANT ALL ON ALL TABLES IN SCHEMA repair TO repair_admin;
GRANT ALL ON ALL SEQUENCES IN SCHEMA repair TO repair_admin;
GRANT USAGE ON SCHEMA repair TO repair_engineer, repair_employee;
GRANT SELECT ON repair.device_type, repair.device, repair.employee,
    repair.fault, repair.engineer TO repair_engineer;
GRANT SELECT ON repair.ticket TO repair_engineer;
GRANT INSERT (employee_id, device_id, fault_id, description),
      UPDATE (status, description, closed_at) ON repair.ticket TO repair_engineer;
GRANT USAGE ON SEQUENCE repair.ticket_id_seq TO repair_engineer;
ALTER TABLE repair.ticket ENABLE ROW LEVEL SECURITY;
CREATE POLICY admin_all ON repair.ticket TO repair_admin USING (true) WITH CHECK (true);
CREATE POLICY engineer_own ON repair.ticket TO repair_engineer
    USING (owner_login = CURRENT_USER) WITH CHECK (owner_login = CURRENT_USER);
-- Представление принадлежит создателю таблицы; раскрывает только номер и статус.
CREATE VIEW repair.ticket_status AS SELECT id, status FROM repair.ticket;
GRANT SELECT ON repair.ticket_status TO repair_employee;
GRANT ALL ON repair.ticket_status TO repair_admin;
COMMIT;
