-- у нас по умолчанию  read committed так что просто бегин
--S1
BEGIN;
--S2
BEGIN;

--S1
select * from pizzeria where name  = 'Pizza Hut';

--S2
UPDATE pizzeria SET rating = 3.6  WHERE id = 1; 
COMMIT;

--S1
select * from pizzeria where name  = 'Pizza Hut';
COMMIT;
select * from pizzeria where name  = 'Pizza Hut';

--S2 
select * from pizzeria where name  = 'Pizza Hut';

--ВЫВОД: при повторном запрове селект (на уровне изоляции READ COMMITTED ) мы каждый раз берем данные на момент запроса а не на момент начала транзакции
