--ловить deadlock будем на стандартной изоляции
--S1
BEGIN;
--S2
BEGIN;
--S1
 UPDATE pizzeria SET rating = 1 WHERE id = 1;
--S2
UPDATE pizzeria SET rating = 5 WHERE id = 2;
-- задумались но не упали.. далее
--S1
 UPDATE pizzeria SET rating = 1 WHERE id = 2;
--S2
UPDATE pizzeria SET rating = 5 WHERE id = 1;
--тут сессия 2 всетаки падает и отказывается проталкивать транзакцию
/*ERROR:  deadlock detected
DETAIL:  Process 35479 waits for ShareLock on transaction 1078; blocked by process 30392.
Process 30392 waits for ShareLock on transaction 1079; blocked by process 35479.
HINT:  See server log for query details.
CONTEXT:  while updating tuple (0,14) in relation "pizzeria"
*/
--S1
COMMIT;
--S2
COMMIT; -- отхватываем ROLLBACK

--дабы сомнений не осталось :
--S1
SELECT * FROM pizzeria; -- видим что рейтинги пицерий с id - 1 и 2 установленны в значение 1, тоесть зачлась транзакция первой сесии
--Вывод: при взаимном ожидании двух и более транзакций, система автоматически убъет все транзакции кроме одной (скорее всего первой) и запишит только ее

