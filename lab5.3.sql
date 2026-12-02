DELIMITER //

CREATE PROCEDURE sp_split_clients_random_cursor()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id INT;
    DECLARE v_name VARCHAR(100);
    DECLARE v_phone VARCHAR(13);
    DECLARE v_id_code VARCHAR(20);
    
    DECLARE v_stamp VARCHAR(30);
    DECLARE v_tbl1 VARCHAR(100);
    DECLARE v_tbl2 VARCHAR(100);

    DECLARE cur_clients CURSOR FOR 
        SELECT id, client_name, phone, id_code FROM clients;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    SET v_stamp = DATE_FORMAT(NOW(), '%Y%m%d_%H%i%s');
    SET v_tbl1 = CONCAT('clients_part1_', v_stamp);
    SET v_tbl2 = CONCAT('clients_part2_', v_stamp);

    SET @sql_create1 = CONCAT('CREATE TABLE ', v_tbl1, ' LIKE clients');
    PREPARE stmt1 FROM @sql_create1;
    EXECUTE stmt1;
    DEALLOCATE PREPARE stmt1;

    SET @sql_create2 = CONCAT('CREATE TABLE ', v_tbl2, ' LIKE clients');
    PREPARE stmt2 FROM @sql_create2;
    EXECUTE stmt2;
    DEALLOCATE PREPARE stmt2;

    OPEN cur_clients;
    read_loop: LOOP
        FETCH cur_clients INTO v_id, v_name, v_phone, v_id_code;
        IF done THEN
            LEAVE read_loop;
        END IF;

        IF RAND() < 0.5 THEN
            SET @target_tbl = v_tbl1;
        ELSE
            SET @target_tbl = v_tbl2;
        END IF;

        SET @sql_ins = CONCAT(
            'INSERT INTO ', @target_tbl, ' (id, client_name, phone, id_code) VALUES (',
            v_id, ', ', QUOTE(v_name), ', ', QUOTE(v_phone), ', ', QUOTE(v_id_code), ')'
        );
        PREPARE stmt_ins FROM @sql_ins;
        EXECUTE stmt_ins;
        DEALLOCATE PREPARE stmt_ins;
    END LOOP;
    CLOSE cur_clients;

    SELECT v_tbl1 AS created_table_1, v_tbl2 AS created_table_2;
END //

DELIMITER ;

