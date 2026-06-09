CREATE DATABASE IF NOT EXISTS test_db;
USE test_db;

CREATE TABLE clients (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE merchandise (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT NOT NULL,
    customer_id INT NOT NULL,
    comment TEXT,
    status ENUM('new', 'complete') DEFAULT 'new',
    order_date DATETIME NOT NULL,
    FOREIGN KEY (item_id) REFERENCES merchandise(id),
    FOREIGN KEY (customer_id) REFERENCES clients(id)
);

INSERT INTO clients (id, name) VALUES
(101, 'Иван Петров'),
(102, 'Мария Сидорова'),
(103, 'Алексей Иванов'),
(104, 'Елена Смирнова'),
(105, 'Дмитрий Козлов'),
(106, 'Ольга Новикова'),
(107, 'Павел Морозов'),
(108, 'Анна Волкова'),
(109, 'Сергей Лебедев'),
(110, 'Татьяна Соколова'),
(111, 'Николай Кузнецов'),
(112, 'Ирина Попова'),
(113, 'Владимир Павлов'),
(114, 'Екатерина Семёнова');

INSERT INTO merchandise (id, name) VALUES
(1, 'Ноутбук'),
(2, 'Мышь'),
(3, 'Клавиатура'),
(4, 'Монитор'),
(5, 'Наушники'),
(6, 'Веб-камера'),
(7, 'Микрофон');