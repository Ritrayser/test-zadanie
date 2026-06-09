SELECT c.name 
FROM clients c
LEFT JOIN orders o ON c.id = o.customer_id AND o.order_date >= DATE_SUB(NOW(), INTERVAL 7 DAY)
WHERE o.id IS NULL;


SELECT c.name, COUNT(*) as orders_count
FROM clients c
INNER JOIN orders o ON c.id = o.customer_id
GROUP BY c.id
ORDER BY orders_count DESC
LIMIT 5;

ALTER TABLE merchandise ADD COLUMN price DECIMAL(10,2) DEFAULT 0;

UPDATE merchandise SET price = 50000 WHERE id = 1;
UPDATE merchandise SET price = 1000 WHERE id = 2;
UPDATE merchandise SET price = 3000 WHERE id = 3;
UPDATE merchandise SET price = 20000 WHERE id = 4;
UPDATE merchandise SET price = 2000 WHERE id = 5;
UPDATE merchandise SET price = 1500 WHERE id = 6;
UPDATE merchandise SET price = 2500 WHERE id = 7;

SELECT c.name, SUM(m.price) as total_sum
FROM clients c
INNER JOIN orders o ON c.id = o.customer_id
INNER JOIN merchandise m ON o.item_id = m.id
GROUP BY c.id
ORDER BY total_sum DESC
LIMIT 10;

SELECT m.name
FROM merchandise m
LEFT JOIN orders o ON m.id = o.item_id AND o.status = 'complete'
WHERE o.id IS NULL;