CREATE SCHEMA injection_lab;

CREATE TABLE injection_lab.users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    role_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password_plain TEXT NOT NULL
);

CREATE TABLE injection_lab.tasks (
    task_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    status TEXT NOT NULL DEFAULT 'new',
    priority TEXT NOT NULL DEFAULT 'medium',
    assignee_username TEXT NOT NULL REFERENCES injection_lab.users(username),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

INSERT INTO injection_lab.users (username, full_name, role_name, email, password_plain) VALUES
('alice', 'Alice Ivanova', 'employee', 'alice@corp.local', 'alice123'),
('bob', 'Bob Petrov', 'manager', 'bob@corp.local', 'bob123'),
('carol', 'Carol Sidorova', 'admin', 'carol@corp.local', 'carol123');

INSERT INTO injection_lab.tasks (title, description, status, priority, assignee_username) VALUES
('Подготовить отчёт', 'Собрать метрики по проекту', 'in_progress', 'high', 'alice'),
('Проверить права доступа', 'Аудит ролей PostgreSQL', 'new', 'critical', 'bob'),
('Обновить регламент', 'Документация по реагированию', 'done', 'medium', 'carol'),
('Закрыть инцидент', 'Проверить журналы событий', 'new', 'high', 'alice');