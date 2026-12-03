CREATE DATABASE OnlineBanking; 

USE OnlineBanking; 

CREATE TABLE Cities ( 

id INT auto_increment primary key, 

    name varchar(100) not null 

); 

CREATE TABLE Transaction_status ( 

id INT auto_increment primary key, 

status_name varchar(50) not null 

); 

CREATE TABLE Clients ( 

id INT auto_increment primary key, 

    client_name varchar(100) not null, 

    phone varchar(13) unique not null, 

    id_code varchar(20) unique 

); 

CREATE TABLE Acount_type ( 

id INT auto_increment primary key, 

    account_type varchar(50) not null 

); 

CREATE TABLE Currencies ( 

id INT auto_increment primary key, 

    currecie_code varchar(4) not null 

); 

CREATE TABLE Account ( 

id INT auto_increment primary key, 

    client_id INT not null, 

    balance decimal(30, 2), 

    type_id INT not null, 

    currency_id INT not null, 

    foreign key (client_id) references Clients(id), 

foreign key (type_id) references Acount_type(id), 

    foreign key (currency_id) references Currencies(id) 

); 

CREATE TABLE Transactions ( 

    id INT auto_increment primary key, 

    sender_account_id INT not null, 

    receiver_account_id INT not null,  

    amount DECIMAL(20,2) not null, 

    status_id INT, 

    FOREIGN KEY (sender_account_id) REFERENCES Account(id), 

    FOREIGN KEY (receiver_account_id) REFERENCES Account(id), 

    FOREIGN KEY (status_id) REFERENCES Transaction_status(id) 

); 

CREATE TABLE Cards ( 

id INT auto_increment primary key, 

    account_id INT not null, 

    card_number varchar(16) unique, 

    foreign key (account_id) REFERENCES Account(id)  

);	 

CREATE TABLE Service_Providers ( 

id INT auto_increment primary key, 

    company_name varchar(100) not null, 

    iban_account varchar(30) unique 

); 

CREATE TABLE Saved_Templates ( 

id INT auto_increment primary key, 

    client_id INT not null, 

    provider_id INT not null, 

    template_name Varchar(100) not null, 

    foreign key (client_id) references Clients(id), 

    foreign key (provider_id) references Service_Providers(id) 

); 

INSERT INTO Cities (name) 

value 

('Київ'), 

('Львів'), 

('Одеса'), 

('Дніпро'), 

('Харків');	 

INSERT INTO Currencies (currecie_code) 

value 

('UAH'),  

('USD'),  

('EUR'),  

('GBP'),  

('PLN'); 

INSERT INTO Clients (client_name, phone, id_code) 

VALUES  

('Сагайдаков Тімур Павлович', '+380991205865', '5897246581') , 

('Шевченко Тарас Григорович', '+380501112233', '1234567890'), 

('Порошенко Петро Олексійович', '+380501112277', '4875320149'), 

('Яценюк Арсеній Петрович', '+380501456277', '4567893210'), 

('Ющенко Віктор Андрійович','38050982277','7531596542'); 

INSERT INTO Acount_type (Account_type) VALUES  

('Дебетовий'), ('Кредитний'), ('Зарплатний'), ('Пенсійний'), ('ФОП'); 

  

INSERT INTO Transaction_status (status_name) VALUES  

('Створено'), ('В обробці'), ('Успішно'), ('Відхилено'), ('Помилка'); 

  

INSERT INTO Service_Providers (company_name, iban_account) VALUES  

('Укрзалізниця', 'UA123456789012345678901234567'), 

('Київстар', 'UA987654321098765432109876543'), 

('Водоканал', 'UA112233445566778899001122334'), 

('Розетка', 'UA998877665544332211009988776'), 

('Обленерго', 'UA555555555555555555555555555'); 

INSERT INTO Account (client_id, balance, type_id, currency_id) 

VALUES  

(1, 1500.50, 1, 1), 

(2, 997.45, 5, 3), 

(3, 5564, 2, 5), 

(4, 1800, 3, 2), 

(5, 4500.55, 4, 4); 

INSERT INTO Transactions (sender_account_id, receiver_account_id, amount, status_id) 

VALUES  

(1, 2, 250.00, 3), 

(1, 3, 350.00, 1), 

(4, 3, 150.00, 5), 

(2, 4, 10000.00, 4), 

(3, 5, 20.00, 3); 

INSERT INTO Cards (account_id, card_number) 

VALUES  

(1, '4149499111112222'), 

(2, '5168755222223333'), 

(3, '4149499333334444'), 

(4, '5168755444445555'), 

(5, '4149499555556666'); 

INSERT INTO Saved_Templates (client_id, provider_id, template_name) 

VALUES  

(1, 1, 'Квиток на поїзд Київ-Львів'), 

(2, 2, 'Мій мобільний зв''язок'), 

(3, 3, 'Оплата за воду'), 

(4, 4, 'Покупки товарів для дому'), 

(5, 5, 'Оплата за світло'); 
