CREATE OR REPLACE FUNCTION injection_lab.list_tasks_safe(sort_field TEXT, sort_direction TEXT)
RETURNS TABLE(task_id INT, title TEXT, priority TEXT, created_at TIMESTAMP, status TEXT) AS $$
DECLARE
    allowed_fields TEXT[] := ARRAY['created_at', 'priority', 'title', 'status'];
    allowed_dirs TEXT[] := ARRAY['ASC', 'DESC'];
    final_field TEXT;
    final_dir TEXT;
BEGIN
    IF sort_field = ANY(allowed_fields) THEN
        final_field := sort_field;
    ELSE
        final_field := 'created_at';
    END IF;

    IF UPPER(sort_direction) = ANY(allowed_dirs) THEN
        final_dir := sort_direction;
    ELSE
        final_dir := 'DESC';
    END IF;

    RETURN QUERY EXECUTE format('
        SELECT task_id, title, priority, created_at, status
        FROM injection_lab.tasks
        ORDER BY %I %s', final_field, final_dir);
END;
$$ LANGUAGE plpgsql STABLE;

-- Тест с безопасным полем
SELECT * FROM injection_lab.list_tasks_safe('title', 'ASC');

-- Тест с вредоносным полем (должен проигнорировать и сортировать по created_at)
SELECT * FROM injection_lab.list_tasks_safe('title; DROP TABLE users; --', 'ASC');