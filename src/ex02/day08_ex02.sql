--запускаем транзакцию в режиме изоляции REPEATABLE READ
--S1
begin transaction isolation level repeatable read;
--S2
begin transaction isolation level repeatable read;

--выбираем значений ретинга из базы
--S1
select * from pizzeria where name  = 'Pizza Hut';
--S2
select * from pizzeria where name  = 'Pizza Hut';

--Изменяем значение рейтинга:
--S1
UPDATE pizzeria SET rating = 4  WHERE id = 1; 
--S2
UPDATE pizzeria SET rating = 3.6  WHERE id = 1; 
--тут видим ошибку изменения ERROR:  could not serialize access due to concurrent update

--завершаем транзакцию 
--S1
COMMIT;
--S2 
COMMIT;
--тут видим что транзакция сессии 2 не прошла и изменения откатились 
--ВЫВОД: при изоляции REPEATABLE READ - кто первый изменил того и тапки, контроль изменений происходит на момент начала транзакции (begin transaction isolation level repeatable read;) 