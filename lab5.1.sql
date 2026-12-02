USE OnlineBanking;

CREATE TABLE IF NOT EXISTS client_notes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    note_text VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER trg_client_notes_before_insert
BEFORE INSERT ON client_notes
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clients WHERE id = NEW.client_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка цілісності: клієнта з таким client_id не існує!';
    END IF;
END //

CREATE TRIGGER trg_client_notes_before_update
BEFORE UPDATE ON client_notes
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clients WHERE id = NEW.client_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка цілісності: неможливо прив’язати до неіснуючого client_id!';
    END IF;
END //

CREATE TRIGGER trg_clients_before_delete_check_notes
BEFORE DELETE ON clients
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM client_notes WHERE client_id = OLD.id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка цілісності: спочатку видаліть нотатки цього клієнта!';
    END IF;
END //

DELIMITER ;

