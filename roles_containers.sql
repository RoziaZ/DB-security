-- Создание ролей-контейнеров (без LOGIN), кроме app_connect (уже существует)
CREATE ROLE app_read_reference NOLOGIN;
CREATE ROLE app_read_main NOLOGIN;
CREATE ROLE app_comments_full NOLOGIN;
CREATE ROLE app_task_write NOLOGIN;
CREATE ROLE app_project_write NOLOGIN;
CREATE ROLE app_history_full NOLOGIN;
CREATE ROLE app_access_log_write NOLOGIN;
CREATE ROLE app_full_access NOLOGIN;

-- Назначение прав ролям-контейнерам
GRANT SELECT ON TABLE app.departments TO app_read_reference;
GRANT SELECT ON TABLE app.positions TO app_read_reference;

GRANT SELECT ON TABLE app.users TO app_read_main;
GRANT SELECT ON TABLE app.projects TO app_read_main;
GRANT SELECT ON TABLE app.tasks TO app_read_main;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app.comments TO app_comments_full;
GRANT USAGE ON SEQUENCE app.comments_comment_id_seq TO app_comments_full;

GRANT SELECT, INSERT, UPDATE ON TABLE app.tasks TO app_task_write;
GRANT USAGE ON SEQUENCE app.tasks_task_id_seq TO app_task_write;
GRANT SELECT ON TABLE app.projects TO app_task_write;

GRANT SELECT, INSERT, UPDATE ON TABLE app.projects TO app_project_write;
GRANT USAGE ON SEQUENCE app.projects_project_id_seq TO app_project_write;

GRANT SELECT, INSERT ON TABLE app.task_history TO app_history_full;
GRANT USAGE ON SEQUENCE app.task_history_history_id_seq TO app_history_full;

GRANT INSERT ON TABLE app.access_logs TO app_access_log_write;
GRANT USAGE ON SEQUENCE app.access_logs_log_id_seq TO app_access_log_write;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_full_access;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO app_full_access;
GRANT CREATE ON SCHEMA app TO app_full_access;