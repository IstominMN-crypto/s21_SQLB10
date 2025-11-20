-- у нас по умолчанию  read committed так что просто бегин
--S1
BEGIN;
--S2
BEGIN;

--S1
SELECT SUM(rating) FROM pizzeria; -- 21.9

--S2
INSERT INTO pizzeria (id, name, rating) VALUES (10, 'Kazan Pizza', 5);
COMMIT;

--S1
SELECT SUM(rating) FROM pizzeria; -- 26.9
COMMIT;
SELECT SUM(rating) FROM pizzeria; -- 26.9

--S2
SELECT SUM(rating) FROM pizzeria; -- 26.9

--Вывод: видим что селект в сесии 1 обрабатывает данные даже не с закрытой транзакции в сессии 2 -- тоесть видит не только изменение но и новые записи, также не требует завершения своей транзакции