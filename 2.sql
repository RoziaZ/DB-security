-- =====================================================
-- СИСТЕМА БРОНИРОВАНИЯ АВИАБИЛЕТОВ
-- Создание ролей и прав
-- =====================================================

-- 1. Создание ролей
CREATE ROLE airline_guest;
CREATE ROLE airline_passenger;
CREATE ROLE airline_operator;
CREATE ROLE airline_admin;

-- 2. Наследование
GRANT airline_guest TO airline_passenger;
GRANT airline_passenger TO airline_operator;
GRANT airline_operator TO airline_admin;

-- 3. Права на базу данных и схему
GRANT CONNECT ON DATABASE flight_booking TO airline_guest;
GRANT USAGE ON SCHEMA airline TO airline_guest;

-- 4. Привилегии для роли airline_guest (гость)
GRANT SELECT ON airline.flights TO airline_guest;

-- 5. Привилегии для роли airline_passenger (пассажир)
GRANT SELECT, INSERT ON airline.bookings TO airline_passenger;
GRANT SELECT, INSERT ON airline.payments TO airline_passenger;
GRANT SELECT (user_id, username, email, full_name) ON airline.users TO airline_passenger;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA airline TO airline_passenger;

-- 6. Привилегии для роли airline_operator (оператор)
GRANT SELECT ON airline.bookings TO airline_operator;
GRANT SELECT ON airline.payments TO airline_operator;
GRANT UPDATE (status) ON airline.bookings TO airline_operator;
GRANT UPDATE (status) ON airline.payments TO airline_operator;

-- 7. Привилегии для роли airline_admin (администратор)
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA airline TO airline_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA airline TO airline_admin;
GRANT CREATE ON SCHEMA airline TO airline_admin;