CREATE TABLE IF NOT EXISTS clients_audit_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT,
    old_name VARCHAR(100),
    new_name VARCHAR(100),
    old_phone VARCHAR(13),
    new_phone VARCHAR(13),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //


CREATE TRIGGER trg_clients_after_update_log
AFTER UPDATE ON clients
FOR EACH ROW
BEGIN
    INSERT INTO clients_audit_log (client_id, old_name, new_name, old_phone, new_phone)
    VALUES (OLD.id, OLD.client_name, NEW.client_name, OLD.phone, NEW.phone);
END //

CREATE TRIGGER trg_providers_forbid_delete
BEFORE DELETE ON service_providers
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Видалення записів із таблиці service_providers заборонено тригером!';
END //


CREATE TRIGGER trg_providers_no_double_zero
BEFORE INSERT ON service_providers
FOR EACH ROW
BEGIN
    IF RIGHT(NEW.iban_account, 2) = '00' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка: IBAN не може закінчуватися двома нулями (00)!';
    END IF;
END //

DELIMITER ;

