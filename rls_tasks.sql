-- Включение RLS
ALTER TABLE app.tasks ENABLE ROW LEVEL SECURITY;

-- Политики для app_user
CREATE POLICY tasks_select_own ON app.tasks
    FOR SELECT TO app_user
    USING (assignee_id = app.get_current_user_id());

CREATE POLICY tasks_insert_own ON app.tasks
    FOR INSERT TO app_user
    WITH CHECK (assignee_id = app.get_current_user_id());

CREATE POLICY tasks_update_own ON app.tasks
    FOR UPDATE TO app_user
    USING (assignee_id = app.get_current_user_id());

CREATE POLICY tasks_delete_own ON app.tasks
    FOR DELETE TO app_user
    USING (assignee_id = app.get_current_user_id());

-- Функция для проверки менеджера проекта
CREATE OR REPLACE FUNCTION app.is_project_manager(project_id INT)
RETURNS BOOLEAN AS $$
    SELECT EXISTS (
        SELECT 1 FROM app.projects p
        WHERE p.project_id = $1
        AND p.owner_id = app.get_current_user_id()
    );
$$ LANGUAGE SQL STABLE;

-- Политики для app_manager
CREATE POLICY tasks_select_managed ON app.tasks
    FOR SELECT TO app_manager
    USING (
        assignee_id = app.get_current_user_id()
        OR app.is_project_manager(project_id)
    );

CREATE POLICY tasks_insert_managed ON app.tasks
    FOR INSERT TO app_manager
    WITH CHECK (
        assignee_id = app.get_current_user_id()
        OR app.is_project_manager(project_id)
    );

CREATE POLICY tasks_update_managed ON app.tasks
    FOR UPDATE TO app_manager
    USING (
        assignee_id = app.get_current_user_id()
        OR app.is_project_manager(project_id)
    );

CREATE POLICY tasks_delete_managed ON app.tasks
    FOR DELETE TO app_manager
    USING (
        assignee_id = app.get_current_user_id()
        OR app.is_project_manager(project_id)
    );

-- Политика для app_admin
CREATE POLICY tasks_admin_all ON app.tasks
    FOR ALL TO app_admin
    USING (true);