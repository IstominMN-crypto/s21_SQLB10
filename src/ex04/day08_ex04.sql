--запускаем транзакции в режиме изоляции SERIALIZABLE
--S1, S2
begin transaction isolation level serializable;

--S1
select * from pizzeria where name  = 'Pizza Hut';

--S2
UPDATE pizzeria SET rating = 3.0  WHERE id = 1; 
COMMIT;

--S1
select * from pizzeria where name  = 'Pizza Hut';
COMMIT;
select * from pizzeria where name  = 'Pizza Hut';

--S2
elect * from pizzeria where name  = 'Pizza Hut'

--ВЫВОД: в режиме изоляции SERIALIZABLE сессия работает со снимком данных на начало транзакции и не учитывает чужие UPDATE/INSERT/DELETE, при конкуренции с чцжими UPDATE/INSERT/DELETE
-- будет вызывать шибку и откат транзакции
