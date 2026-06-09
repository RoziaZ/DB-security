GRANT app_connect TO app_user;
GRANT app_read_reference TO app_user;
GRANT app_read_main TO app_user;
GRANT app_task_write TO app_user;
GRANT app_comments_full TO app_user;
GRANT app_history_full TO app_user;
GRANT app_access_log_write TO app_user;

GRANT app_user TO app_manager;
GRANT app_project_write TO app_manager;
GRANT SELECT (is_internal), UPDATE (is_internal) ON TABLE app.comments TO app_manager;

GRANT app_manager TO app_admin;
GRANT app_full_access TO app_admin;