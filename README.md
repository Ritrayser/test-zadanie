# 1. Создать БД
mysql -u root -p < create_db.sql

# 2. Запустить импорт
php import.php test_data.csv

# 3. Выполнить запросы
mysql -u root -p test_db < queries.sql

# 4. Создать индексы
mysql -u root -p test_db < indexes.sql