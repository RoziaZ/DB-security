ALTER TABLE app.comments ENABLE ROW LEVEL SECURITY;

-- app_user: видит свои комментарии и комментарии к своим задачам (не внутренние)
CREATE POLICY comments_user_select ON app.comments
    FOR SELECT TO app_user
    USING (
        user_id = app.get_current_user_id()
        OR (
            task_id IN (SELECT task_id FROM app.tasks WHERE assignee_id = app.get_current_user_id())
            AND is_internal = false
        )
    );

CREATE POLICY comments_user_insert ON app.comments
    FOR INSERT TO app_user
    WITH CHECK (
        user_id = app.get_current_user_id()
        AND task_id IN (SELECT task_id FROM app.tasks WHERE assignee_id = app.get_current_user_id())
        AND is_internal = false
    );

-- app_manager: видит всё
CREATE POLICY comments_manager_all ON app.comments
    FOR ALL TO app_manager
    USING (true);

-- app_admin: всё
CREATE POLICY comments_admin_all ON app.comments
    FOR ALL TO app_admin
    USING (true);