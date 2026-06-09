-- Индексы для оптимизации запросов

-- Для запроса 2a (клиенты без заказов за 7 дней)
CREATE INDEX idx_orders_customer_date ON orders(customer_id, order_date);
-- Обоснование: ускоряет JOIN по customer_id и фильтрацию по дате

-- Для запроса 2b (топ-5 по количеству заказов)
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
-- Обоснование: ускоряет GROUP BY customer_id и подсчёт заказов

-- Для запроса 2c (топ-10 по сумме)
CREATE INDEX idx_orders_item_id ON orders(item_id);
CREATE INDEX idx_merchandise_id_price ON merchandise(id, price);
-- Обоснование: первый ускоряет JOIN с merchandise, второй делает покрывающий индекс

-- Для запроса 2d (товары без завершённых заказов)
CREATE INDEX idx_orders_item_status ON orders(item_id, status);
-- Обоснование: ускоряет поиск по item_id и фильтрацию по статусу 'complete'

-- Индексы для внешних ключей (ускоряют вставку и проверки)
CREATE INDEX idx_clients_id ON clients(id);
CREATE INDEX idx_merchandise_id ON merchandise(id);