CREATE DATABASE IF NOT EXISTS OnlineBanking;
USE OnlineBanking;

-- =====================================================================
-- 1. БЕЗПЕЧНЕ ВИДАЛЕННЯ СТАРИХ ТАБЛИЦЬ
-- =====================================================================
-- Вимикаємо перевірку ключів на час видалення, щоб видалити старі таблиці без конфліктів
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS saved_templates;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS cards;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS account; -- видаляємо стару таблицю без 's', яка блокувала currencies
DROP TABLE IF EXISTS service_providers;
DROP TABLE IF EXISTS transaction_status;
DROP TABLE IF EXISTS currencies;
DROP TABLE IF EXISTS account_type;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS cities;

SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================================
-- 2. СТВОРЕННЯ ТАБЛИЦЬ (ENGINE = INNODB)
-- =====================================================================
CREATE TABLE cities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
) ENGINE = INNODB;

CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    phone VARCHAR(13) NOT NULL UNIQUE,
    id_code VARCHAR(20) NOT NULL UNIQUE
) ENGINE = INNODB;

CREATE TABLE account_type (
    id INT AUTO_INCREMENT PRIMARY KEY,
    account_type VARCHAR(50) NOT NULL
) ENGINE = INNODB;

CREATE TABLE currencies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    currency_code VARCHAR(10) NOT NULL
) ENGINE = INNODB;

CREATE TABLE transaction_status (
    id INT AUTO_INCREMENT PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL
) ENGINE = INNODB;

CREATE TABLE service_providers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    iban_account VARCHAR(34) NOT NULL
) ENGINE = INNODB;

CREATE TABLE accounts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    type_id INT NOT NULL,
    currency_id INT NOT NULL
) ENGINE = INNODB;

CREATE TABLE cards (
    id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    card_number VARCHAR(16) NOT NULL UNIQUE
) ENGINE = INNODB;

CREATE TABLE transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sender_account_id INT NOT NULL,
    receiver_account_id INT NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    status_id INT NOT NULL
) ENGINE = INNODB;

CREATE TABLE saved_templates (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    provider_id INT NOT NULL,
    template_name VARCHAR(100) NOT NULL
) ENGINE = INNODB;

-- =====================================================================
-- 3. ДОДАВАННЯ ЗОВНІШНІХ КЛЮЧІВ ЧЕРЕЗ ALTER TABLE
-- =====================================================================
ALTER TABLE accounts
    ADD CONSTRAINT FK_accounts_client FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE,
    ADD CONSTRAINT FK_accounts_type FOREIGN KEY (type_id) REFERENCES account_type(id),
    ADD CONSTRAINT FK_accounts_currency FOREIGN KEY (currency_id) REFERENCES currencies(id);

ALTER TABLE cards
    ADD CONSTRAINT FK_cards_accounts FOREIGN KEY (account_id) REFERENCES accounts(id) ON DELETE CASCADE;

ALTER TABLE transactions
    ADD CONSTRAINT FK_transactions_sender FOREIGN KEY (sender_account_id) REFERENCES accounts(id),
    ADD CONSTRAINT FK_transactions_receiver FOREIGN KEY (receiver_account_id) REFERENCES accounts(id),
    ADD CONSTRAINT FK_transactions_status FOREIGN KEY (status_id) REFERENCES transaction_status(id);

ALTER TABLE saved_templates
    ADD CONSTRAINT FK_templates_client FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE,
    ADD CONSTRAINT FK_templates_provider FOREIGN KEY (provider_id) REFERENCES service_providers(id) ON DELETE CASCADE;

-- =====================================================================
-- 4. СТВОРЕННЯ ДОДАТКОВИХ ІНДЕКСІВ
-- =====================================================================
CREATE INDEX idx_transactions_amount ON transactions(amount);
CREATE INDEX idx_transactions_sender ON transactions(sender_account_id);

-- =====================================================================
-- 5. ВСТАВКА ДАНИХ (по 10 INSERT у кожну таблицю)
-- =====================================================================
INSERT INTO cities (name) VALUES 
('Київ'), ('Львів'), ('Одеса'), ('Харків'), ('Дніпро'),
('Вінниця'), ('Запоріжжя'), ('Івано-Франківськ'), ('Тернопіль'), ('Полтава');

INSERT INTO clients (id, client_name, phone, id_code) VALUES 
(101, 'Олександр Мельник', '+380671110001', '3101111111'),
(102, 'Тетяна Шевченко',  '+380671110002', '3102222222'),
(103, 'Андрій Бондаренко', '+380671110003', '3103333333'),
(104, 'Марія Коваль',      '+380671110004', '3104444444'),
(105, 'Іван Петренко',     '+380509999999', '3105555555'),
(106, 'Олена Коваленко',   '+380679999999', '3106666666'),
(107, 'Сергій Ткаченко',   '+380671110007', '3107777777'),
(108, 'Наталія Кравченко', '+380671110008', '3108888888'),
(109, 'Василь Олійник',    '+380671110009', '3109999999'),
(110, 'Юлія Поліщук',     '+380671110010', '3110000000');

INSERT INTO account_type (account_type) VALUES 
('Поточний'), ('Депозитний'), ('Кредитний'), ('Зарплатний'), ('Ощадний'),
('Соціальний'), ('ФОП Спрощений'), ('ФОП Загальний'), ('Інвестиційний'), ('Юридичний');

INSERT INTO currencies (currency_code) VALUES 
('UAH'), ('USD'), ('EUR'), ('GBP'), ('PLN'),
('CHF'), ('CAD'), ('JPY'), ('CZK'), ('SEK');

INSERT INTO transaction_status (status_name) VALUES 
('Виконано'), ('В обробці'), ('Відхилено'), ('Скасовано клієнтом'), ('Заблоковано банком'),
('Очікує підтвердження'), ('Повернено'), ('Помилка шлюзу'), ('Перевірка фінмоніторингу'), ('Завершено з комісією');

INSERT INTO service_providers (company_name, iban_account) VALUES 
('ДТЕК Київські Електромережі', 'UA113000010000026001111111111'),
('Київводоканал',               'UA223000010000026002222222222'),
('Київські Газові Мережі',      'UA333000010000026003333333333'),
('Київстар',                    'UA443000010000026004444444444'),
('Vodafone Україна',            'UA553000010000026005555555555'),
('Lifecell',                    'UA663000010000026006666666666'),
('Воля Кабель',                 'UA773000010000026007777777777'),
('Megogo',                      'UA883000010000026008888888888'),
('Нова Пошта',                  'UA993000010000026009999999999'),
('Укртелеком',                  'UA003000010000026000000000000');

INSERT INTO accounts (id, client_id, balance, type_id, currency_id) VALUES 
(1, 101, 12500.00, 1, 1),
(2, 102, 34000.50, 4, 1),
(3, 103, 1500.00,  3, 1),
(4, 104, 8200.00,  1, 2),
(5, 105, 75000.00, 1, 1),
(6, 105, 3200.00,  2, 2),
(7, 106, 9500.00,  1, 1),
(8, 107, 450.00,   1, 1),
(9, 108, 18300.00, 4, 1),
(10, 109, 2100.00, 1, 1);

INSERT INTO cards (account_id, card_number) VALUES 
(1, '4149490000000001'),
(2, '4149490000000002'),
(3, '4149490000000003'),
(4, '5168750000000004'),
(5, '4149490000000005'),
(6, '5168750000000006'),
(7, '4149490000000007'),
(8, '5168750000000008'),
(9, '4149490000000009'),
(10, '4149490000000010');

INSERT INTO transactions (sender_account_id, receiver_account_id, amount, status_id) VALUES 
(5, 1, 15500.00, 1),
(5, 7, 24000.00, 1),
(5, 2, 3200.00, 1),
(1, 2, 500.00, 1),
(2, 3, 12000.00, 1),
(3, 5, 850.00, 1),
(7, 1, 4300.00, 1),
(8, 9, 150.00, 3),
(9, 10, 7800.00, 1),
(10, 7, 950.00, 1);

INSERT INTO saved_templates (client_id, provider_id, template_name) VALUES 
(101, 1, 'Світло квартира'),
(101, 2, 'Вода вдома'),
(102, 4, 'Мій мобільний'),
(103, 3, 'Газ дача'),
(104, 8, 'Підписка Megogo'),
(105, 1, 'Оплата за світло'),
(105, 5, 'Поповнення Vodafone'),
(106, 7, 'Інтернет Воля'),
(107, 9, 'Доставка посилок'),
(108, 6, 'Номер сина');
