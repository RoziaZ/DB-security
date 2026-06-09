-- =====================================================
-- РОЛИ-КОНТЕЙНЕРЫ (без LOGIN)
-- =====================================================
CREATE ROLE app_connect NOLOGIN;
GRANT CONNECT ON DATABASE corporate_tasks TO app_connect;
GRANT USAGE ON SCHEMA app TO app_connect;

CREATE ROLE app_read_all NOLOGIN;
GRANT app_connect TO app_read_all;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_read_all;

CREATE ROLE app_read_reference NOLOGIN;
GRANT SELECT ON TABLE app.departments TO app_read_reference;
GRANT SELECT ON TABLE app.positions TO app_read_reference;

CREATE ROLE app_task_worker NOLOGIN;
GRANT app_read_reference TO app_task_worker;
GRANT SELECT ON TABLE app.tasks TO app_task_worker;
GRANT SELECT ON TABLE app.projects TO app_task_worker;
GRANT SELECT, INSERT ON TABLE app.comments TO app_task_worker;
GRANT USAGE ON SEQUENCE app.comments_comment_id_seq TO app_task_worker;

CREATE ROLE app_internal_comments NOLOGIN;
GRANT SELECT, UPDATE (is_internal) ON TABLE app.comments TO app_internal_comments;

CREATE ROLE app_history_read NOLOGIN;
GRANT SELECT ON TABLE app.task_history TO app_history_read;

CREATE ROLE app_audit_read NOLOGIN;
GRANT SELECT ON TABLE app.access_logs TO app_audit_read;

-- =====================================================
-- ПОЛЬЗОВАТЕЛЬСКИЕ РОЛИ (с LOGIN)
-- =====================================================
-- 1. Обычный пользователь
CREATE ROLE app_user WITH LOGIN PASSWORD 'UserPass123!' INHERIT CONNECTION LIMIT 20;
GRANT app_connect, app_read_reference, app_task_worker TO app_user;
GRANT SELECT ON TABLE app.users TO app_user;

-- 2. Менеджер
CREATE ROLE app_manager WITH LOGIN PASSWORD 'ManagerPass456!' INHERIT CONNECTION LIMIT 50;
GRANT app_user TO app_manager;
GRANT app_internal_comments, app_history_read TO app_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE app.projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE app.tasks TO app_manager;
GRANT ALL ON TABLE app.comments TO app_manager;
GRANT INSERT ON TABLE app.task_history TO app_manager;

-- 3. Администратор
CREATE ROLE app_admin WITH LOGIN PASSWORD 'AdminPass789!' CREATEDB INHERIT CONNECTION LIMIT 10;
GRANT app_manager TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO app_admin;
GRANT CREATE ON SCHEMA app TO app_admin;
GRANT app_audit_read TO app_admin;
GRANT SELECT, INSERT ON TABLE app.access_logs TO app_admin;

-- =====================================================
-- КОНКРЕТНЫЕ ПОЛЬЗОВАТЕЛИ БД
-- =====================================================
CREATE USER dev_alice WITH PASSWORD 'AliceDev123!';
CREATE USER pm_bob WITH PASSWORD 'BobPM456!';
CREATE USER admin_diana WITH PASSWORD 'DianaAdmin012!';

GRANT app_user TO dev_alice;
GRANT app_manager TO pm_bob;
GRANT app_admin TO admin_diana;