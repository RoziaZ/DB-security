-- =====================================================
-- СОЗДАНИЕ СХЕМЫ И ТАБЛИЦ ДЛЯ corporate_tasks
-- =====================================================
CREATE SCHEMA IF NOT EXISTS app;

-- Отделы
CREATE TABLE IF NOT EXISTS app.departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- Должности
CREATE TABLE IF NOT EXISTS app.positions (
    position_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    level INTEGER NOT NULL CHECK (level BETWEEN 1 AND 5)
);

-- Пользователи
CREATE TABLE IF NOT EXISTS app.users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    department_id INTEGER REFERENCES app.departments(department_id),
    position_id INTEGER REFERENCES app.positions(position_id),
    is_active BOOLEAN DEFAULT TRUE
);

-- Проекты
CREATE TABLE IF NOT EXISTS app.projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES app.users(user_id),
    department_id INTEGER REFERENCES app.departments(department_id),
    status VARCHAR(20) DEFAULT 'active'
        CHECK (status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')),
    budget NUMERIC(12,2)
);

-- Задачи
CREATE TABLE IF NOT EXISTS app.tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES app.projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(20) DEFAULT 'todo'
        CHECK (status IN ('todo', 'in_progress', 'review', 'done', 'cancelled')),
    priority INTEGER DEFAULT 3 CHECK (priority BETWEEN 1 AND 5),
    assignee_id INTEGER REFERENCES app.users(user_id),
    created_by INTEGER REFERENCES app.users(user_id),
    estimated_hours NUMERIC(6,2),
    due_date DATE
);

-- Комментарии
CREATE TABLE IF NOT EXISTS app.comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES app.tasks(task_id),
    user_id INTEGER REFERENCES app.users(user_id),
    content TEXT NOT NULL,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- История изменений
CREATE TABLE IF NOT EXISTS app.task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES app.tasks(task_id),
    changed_by INTEGER REFERENCES app.users(user_id),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    field_name VARCHAR(50) NOT NULL,
    old_value TEXT,
    new_value TEXT
);

-- Логи доступа
CREATE TABLE IF NOT EXISTS app.access_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app.users(user_id),
    action VARCHAR(50) NOT NULL,
    resource_type VARCHAR(50),
    resource_id INTEGER,
    ip_address INET,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- ТЕСТОВЫЕ ДАННЫЕ
-- =====================================================
INSERT INTO app.departments (name, description) VALUES
('IT Department', 'Information Technology'),
('Marketing', 'Marketing and Communications')
ON CONFLICT DO NOTHING;

INSERT INTO app.positions (title, level) VALUES
('Intern', 1),
('Junior Specialist', 2),
('Specialist', 3),
('Senior Specialist', 4),
('Manager', 5)
ON CONFLICT DO NOTHING;

INSERT INTO app.users (username, email, password_hash, full_name, department_id, position_id) VALUES
('alice', 'alice@company.com', 'hash1', 'Alice Johnson', 1, 5),
('bob', 'bob@company.com', 'hash2', 'Bob Smith', 1, 4),
('charlie', 'charlie@company.com', 'hash3', 'Charlie Brown', 1, 3),
('diana', 'diana@company.com', 'hash4', 'Diana Prince', 2, 3)
ON CONFLICT DO NOTHING;

INSERT INTO app.projects (name, owner_id, department_id, status, budget) VALUES
('Website Redesign', 1, 1, 'active', 50000.00),
('Mobile App', 1, 1, 'planning', 100000.00)
ON CONFLICT DO NOTHING;

INSERT INTO app.tasks (project_id, title, status, priority, assignee_id, created_by, estimated_hours) VALUES
(1, 'Design homepage', 'in_progress', 1, 2, 1, 40),
(1, 'Implement navigation', 'todo', 2, 3, 1, 20),
(2, 'Requirements analysis', 'done', 1, 1, 1, 24)
ON CONFLICT DO NOTHING;

INSERT INTO app.comments (task_id, user_id, content, is_internal) VALUES
(1, 1, 'Please make responsive', false),
(1, 2, 'Working on it', false),
(2, 1, 'Internal note: need backend support', true)
ON CONFLICT DO NOTHING;