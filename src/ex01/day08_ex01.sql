--проверяем уровень изоляции:
SHOW TRANSACTION ISOLATION LEVEL;
--открываем транзакцию в сесии 1
BEGIN;
--открываем транзакцию в сесии 2
BEGIN;

--проверяем значение рейтинга в сесии 1
select * from pizzeria where name  = 'Pizza Hut';
--проверяем значение рейтинга в сесии 2
select * from pizzeria where name  = 'Pizza Hut';

--меняем значение рейтинга для сессии 1
UPDATE pizzeria SET rating = 4  WHERE id = 1;
--меняем значение рейтинга для сессии 2
UPDATE pizzeria SET rating = 3.6  WHERE id = 1;

--завершаем трнзакцию для сессии 1 
COMMIT;
--завершаем трнзакцию для сессии 2 
COMMIT;

--Проверяем значение рейтинга в сесии 1
select * from pizzeria where name  = 'Pizza Hut';
--Проверяем значение рейтинга в сесии 2
select * from pizzeria where name  = 'Pizza Hut';

--ВЫВОД: последняя подтвержденная транзакция и бедет результирующим значением записанным в базу 