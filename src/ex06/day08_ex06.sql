--запускаем транзакцию в режиме изоляции REPEATABLE READ
--S1
begin transaction isolation level repeatable read;
--S2
begin transaction isolation level repeatable read;

--S1
SELECT SUM(rating) FROM pizzeria; -- 26.9

--S2
INSERT INTO pizzeria (id, name, rating) VALUES (11, 'Kazan Pizza 2', 4);
COMMIT;

--S1
SELECT SUM(rating) FROM pizzeria; -- 26.9
COMMIT;
SELECT SUM(rating) FROM pizzeria; -- 30.9

--S2
SELECT SUM(rating) FROM pizzeria; -- 30.9

--Вывод:  в режиме изоляции REPEATABLE READ результаты чужих транзакций мы видим только по завершению своей текущей, работаем со снимком созданным на момент начала транзакции
