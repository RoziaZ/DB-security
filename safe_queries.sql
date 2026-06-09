-- Безопасная аутентификация (prepared statement)
PREPARE login_safe(text, text) AS
SELECT user_id, username, role_name
FROM injection_lab.users
WHERE username = $1 AND password_plain = $2;

-- Проверка с правильными данными
EXECUTE login_safe('alice', 'alice123');

-- Проверка с вредоносным вводом (должно вернуть 0 строк)
EXECUTE login_safe(''' OR 1=1 --', 'anything');

-- Безопасный поиск по статусу
PREPARE search_by_status_safe(text) AS
SELECT task_id, title, status, priority
FROM injection_lab.tasks
WHERE status = $1;

EXECUTE search_by_status_safe('new');
EXECUTE search_by_status_safe(''' OR 1=1 --');