USE computer_firm;
SELECT DISTINCT maker, type 
FROM Product 
WHERE type = 'Laptop' 
ORDER BY maker ASC;

USE airport;
SELECT SUBSTRING_INDEX(name, ' ', -1) AS surname 
FROM Passenger 
WHERE SUBSTRING_INDEX(name, ' ', -1) NOT LIKE 'J%';

USE computer_firm;
SELECT DISTINCT p.maker 
FROM Product p
JOIN Laptop l ON p.model = l.model 
WHERE l.speed <= 500;

USE computer_firm;
SELECT DISTINCT maker 
FROM Product 
WHERE type = 'PC' 
  AND maker = SOME (SELECT maker FROM Product WHERE type = 'Laptop');

USE computer_firm;
SELECT DISTINCT maker 
FROM Product 
WHERE type = 'Printer' 
  AND maker IN (
      SELECT p.maker 
      FROM Product p
      JOIN PC ON p.model = PC.model 
      WHERE PC.speed = (SELECT MAX(speed) FROM PC)
  );

USE recycling;
SELECT DATE_FORMAT(date, '%d.%m.%Y') AS formatted_date 
FROM Income;

USE computer_firm;
SELECT model, COUNT(*) AS pc_count, AVG(price) AS avg_price 
FROM PC 
GROUP BY model 
HAVING AVG(price) < 800;

USE computer_firm;
SELECT p.maker,
       (SELECT COUNT(DISTINCT PC.model) FROM PC JOIN Product p1 ON PC.model = p1.model WHERE p1.maker = p.maker) AS pc,
       (SELECT COUNT(DISTINCT Laptop.model) FROM Laptop JOIN Product p2 ON Laptop.model = p2.model WHERE p2.maker = p.maker) AS laptop,
       (SELECT COUNT(DISTINCT Printer.model) FROM Printer JOIN Product p3 ON Printer.model = p3.model WHERE p3.maker = p.maker) AS printer
FROM Product p
GROUP BY p.maker;

USE ships;
SELECT s.name, c.numGuns, c.bore, c.displacement, c.type, c.country, s.launched, s.class
FROM Ships s
JOIN Classes c ON s.class = c.class
WHERE (
    (CASE WHEN c.numGuns = 9 THEN 1 ELSE 0 END) +
    (CASE WHEN c.bore = 16 THEN 1 ELSE 0 END) +
    (CASE WHEN c.displacement = 46000 THEN 1 ELSE 0 END) +
    (CASE WHEN c.type = 'bb' THEN 1 ELSE 0 END) +
    (CASE WHEN c.country = 'Japan' THEN 1 ELSE 0 END) +
    (CASE WHEN s.launched = 1916 THEN 1 ELSE 0 END) +
    (CASE WHEN s.class = 'Revenge' THEN 1 ELSE 0 END)
) >= 3;


USE computer_firm;
SELECT p.maker, p.model, p.type, pc.price
FROM Product p 
JOIN PC pc ON p.model = pc.model
WHERE p.maker = 'B'
UNION
SELECT p.maker, p.model, p.type, l.price
FROM Product p 
JOIN Laptop l ON p.model = l.model
WHERE p.maker = 'B'
UNION
SELECT p.maker, p.model, p.type, pr.price
FROM Product p 
JOIN Printer pr ON p.model = pr.model
WHERE p.maker = 'B';


USE  OnlineBanking;
SELECT t.*
FROM transactions t
JOIN account a ON t.sender_account_id = a.id
WHERE a.client_id = 105 AND t.amount > 10000;

USE  OnlineBanking;
SELECT 
    c.id AS client_id, 
    c.client_name, 
    SUM(t.amount) AS total_sum, 
    AVG(t.amount) AS avg_transaction
FROM transactions t
JOIN account a ON t.sender_account_id = a.id
JOIN clients c ON a.client_id = c.id
GROUP BY c.id, c.client_name;
