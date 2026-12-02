DELIMITER //

CREATE PROCEDURE sp_insert_provider(
    IN p_company_name VARCHAR(100),
    IN p_iban_account VARCHAR(34)
)
BEGIN
    INSERT INTO service_providers (company_name, iban_account)
    VALUES (p_company_name, p_iban_account);
    
    SELECT LAST_INSERT_ID() AS new_provider_id, p_company_name AS company_name, p_iban_account AS iban_account;
END //


CREATE PROCEDURE sp_add_template_by_names(
    IN p_client_name VARCHAR(100),
    IN p_company_name VARCHAR(100),
    IN p_template_name VARCHAR(100)
)
BEGIN
    DECLARE v_client_id INT;
    DECLARE v_provider_id INT;

    SELECT id INTO v_client_id FROM clients WHERE client_name = p_client_name LIMIT 1;
    SELECT id INTO v_provider_id FROM service_providers WHERE company_name = p_company_name LIMIT 1;

    IF v_client_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Клієнта з таким іменем не знайдено';
    ELSEIF v_provider_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Провайдера з такою назвою не знайдено';
    ELSE
        INSERT INTO saved_templates (client_id, provider_id, template_name)
        VALUES (v_client_id, v_provider_id, p_template_name);
        
        SELECT LAST_INSERT_ID() AS template_id, v_client_id AS client_id, v_provider_id AS provider_id, p_template_name AS template_name;
    END IF;
END //


CREATE PROCEDURE sp_insert_10_noname_providers()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 10 DO
        INSERT INTO service_providers (company_name, iban_account)
        VALUES (
            CONCAT('Noname', i),
            CONCAT('UA003000010000026000000000', LPAD(i, 3, '0'))
        );
        SET i = i + 1;
    END WHILE;
    SELECT 'Успішно додано 10 записів Noname1..Noname10' AS message;
END //


CREATE FUNCTION fn_get_max_account_balance()
RETURNS DECIMAL(15, 2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_max DECIMAL(15, 2);
    SELECT MAX(balance) INTO v_max FROM accounts;
    RETURN IFNULL(v_max, 0.00);
END //

CREATE PROCEDURE sp_show_max_balance()
BEGIN
    SELECT fn_get_max_account_balance() AS max_balance;
END //

DELIMITER ;

