ЛАБОРАТОРНАЯ РАБОТА № 4
Основы проектирования баз данных, вариант 8

Распакуйте архив, например, в C:\Users\user\Documents\lab4.
Команды ниже используют этот путь. В отчёт вставляйте скриншоты
всего экрана с командой и фактическим результатом. Пароли на снимки
не включайте. Скрипты создания и вставки запускайте один раз в новой базе.

1. PostgreSQL. Задание 1 — Пункт проката спортивного инвентаря
----------------------------------------------------------------

В SQL Shell (psql) подключитесь к localhost:5432, базе postgres,
пользователь postgres. Используйте свой пароль PostgreSQL.

CREATE USER lab4_renter;
\password lab4_renter
CREATE DATABASE lab4_rental OWNER lab4_renter;
\du lab4_renter
\l lab4_rental
\c lab4_rental lab4_renter
\conninfo
\i 'C:/Users/user/Documents/lab4/01_PostgreSQL/01_create.sql'

Скриншоты: роль, владелец базы, подключение под своей ролью и создание таблиц.

Введите три записи вручную, по одной в каждую таблицу:

INSERT INTO client (client_id, full_name, phone)
VALUES (1, 'Смирнов А.В.', '+79001234567');

INSERT INTO inventory (inventory_number, name, type, item_condition, deposit_value)
VALUES (101, 'Лыжи', 'Зимний', 'Исправен', 3000);

INSERT INTO rental
    (rental_id, client_id, inventory_number, issue_date, return_date,
     rental_amount, deposit_amount, status)
VALUES (1, 1, 101, '2026-01-10', '2026-01-12', 800, 3000, 'Закрыта');

\i 'C:/Users/user/Documents/lab4/01_PostgreSQL/02_insert.sql'
\i 'C:/Users/user/Documents/lab4/01_PostgreSQL/03_check.sql'

Скриншоты: ручные INSERT, загрузка скрипта, структура трёх таблиц,
подсчёт 11 + 11 + 11 и итог 33 записи. Если скрипт прокрутил вывод,
команды \d client, \d inventory и \d rental можно повторить по отдельности.

В отчёт: «Создал свою роль и базу. Перенёс модель проката из ЛР 3.
У каждой таблицы есть первичный ключ, обязательные поля и CHECK.
Три записи добавил вручную, ещё тридцать загрузил через \i».

Демонстрация удаления:

\pset null '[NULL]'
SELECT rental_id, client_id, inventory_number
FROM rental WHERE rental_id IN (2, 3) ORDER BY rental_id;

DELETE FROM client WHERE client_id = 2;
SELECT * FROM rental WHERE rental_id = 2;

DELETE FROM inventory WHERE inventory_number = 103;
SELECT rental_id, client_id, inventory_number
FROM rental WHERE rental_id = 3;

Скриншоты: обе аренды до изменений; аренда № 2 исчезла после CASCADE;
у аренды № 3 после SET NULL сохранилась строка со значением [NULL].

В отчёт: «При удалении клиента была удалена связанная аренда.
При удалении инвентаря аренда сохранилась, ссылка на предмет стала NULL».

Сначала сохраните скриншоты, затем удалите данные, таблицы и базу:

DELETE FROM rental WHERE rental_id BETWEEN 1 AND 11;
DELETE FROM inventory WHERE inventory_number BETWEEN 101 AND 111;
DELETE FROM client WHERE client_id BETWEEN 1 AND 11;
DROP TABLE rental;
DROP TABLE inventory;
DROP TABLE client;
\dt
\c postgres postgres
DROP DATABASE lab4_rental;
\l lab4_rental

Скриншоты: каждый DELETE с WHERE, удаление таблиц и базы.
В отчёт: «Сначала удалил строки отдельными командами с WHERE, затем
дочернюю таблицу и родительские таблицы. Для удаления базы переключился на postgres».

2. MySQL. Задание 2 — роли и ограничения
----------------------------------------------------------------

В MySQL Command Line Client войдите как root. В CREATE USER замените
VashiParol_42! своим учебным паролем.

SELECT VERSION();
CREATE DATABASE lab4_mysql CHARACTER SET utf8mb4;
CREATE ROLE 'lab4_mysql_role';
CREATE USER 'lab4_mysql_user'@'localhost' IDENTIFIED BY 'VashiParol_42!';
GRANT ALL PRIVILEGES ON lab4_mysql.* TO 'lab4_mysql_role';
GRANT 'lab4_mysql_role' TO 'lab4_mysql_user'@'localhost';
SET DEFAULT ROLE 'lab4_mysql_role' TO 'lab4_mysql_user'@'localhost';
SHOW DATABASES LIKE 'lab4_mysql';
SHOW GRANTS FOR 'lab4_mysql_role';
SHOW GRANTS FOR 'lab4_mysql_user'@'localhost';
exit

В cmd подключитесь под новой учётной записью:

"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u lab4_mysql_user -p lab4_mysql

Внутри MySQL:

SOURCE C:/Users/user/Documents/lab4/02_MySQL/01_create.sql
SOURCE C:/Users/user/Documents/lab4/02_MySQL/02_insert.sql
SOURCE C:/Users/user/Documents/lab4/02_MySQL/03_check.sql

Для демонстрации ручной вставки можно ввести три INSERT из 02_insert.sql
вместо запуска этого файла. После вставки проведите проверки из раздела 4.

Скриншоты: новая база, роль и права, затем подключение под новым
пользователем с активной ролью, структура таблиц, данные и проверки.

В отчёт: «В MySQL права назначил групповой роли, а роль выдал учётной
записи пользователь@хост и активировал по умолчанию. Идентификаторы
генерируются через AUTO_INCREMENT. Внешние ключи проверяет InnoDB.
Для CHECK на дату рождения использовал фиксированный диапазон дат».

3. SQLite. Задание 2 — файл базы и ограничения
----------------------------------------------------------------

В cmd:

cd /d "C:\Users\user\Documents\lab4\03_SQLite"
sqlite3.exe lab4_sqlite.sqlite

Внутри SQLite:

.databases
.headers on
.mode column
.read 01_create.sql
.read 02_insert.sql
.read 03_check.sql

Для демонстрации ручной вставки можно ввести три INSERT из 02_insert.sql
вместо запуска этого файла. После вставки проведите проверки из раздела 4.

При желании отдельно выполните CREATE ROLE lab4_reader; и покажите
ожидаемую ошибку синтаксиса.

Скриншоты: путь к файлу, структура и данные, PRAGMA foreign_keys = 1,
результат integrity_check = ok, ошибки ограничений и каскадное удаление.

В отчёт: «В SQLite база хранится в файле, доступ регулируется правами
на файл. Серверных ролей и GRANT нет. Идентификаторы генерируются
через INTEGER PRIMARY KEY. Для проверки внешних ключей включил
PRAGMA foreign_keys = ON. Дату рождения храню как текст YYYY-MM-DD
с проверкой формата и диапазона».

4. Проверки после 03_check.sql в MySQL и SQLite
----------------------------------------------------------------

Команды ниже вводятся по одной. Первые пятнадцать должны вернуть ошибки.
В отчёте подпишите, какое ограничение сработало. Можно разместить
несколько проверок на одном полноэкранном скриншоте, если всё читается.

INSERT INTO job (id_p, job) VALUES (1, 'Teacher');
INSERT INTO job (job) VALUES ('Doctor');
INSERT INTO job (job) VALUES (NULL);
UPDATE person SET fio = NULL WHERE id = 1;
UPDATE person SET gender = NULL WHERE id = 1;
UPDATE person SET bdate = NULL WHERE id = 1;
UPDATE person SET gender = 'other' WHERE id = 1;
UPDATE person SET bdate = '2999-01-01' WHERE id = 1;
UPDATE person SET fk_job = 999999 WHERE id = 1;
UPDATE phone SET fk_person = NULL WHERE id = 1;
UPDATE phone SET phone = NULL WHERE id = 1;
UPDATE phone SET phone = '12345' WHERE id = 1;
UPDATE phone SET fk_person = 999999 WHERE id = 1;
INSERT INTO phone (fk_person, phone) VALUES (1, '+79001234567');
DELETE FROM job WHERE id_p = 1;

Затем покажите каскад. Первый SELECT вернёт телефон, второй — пустой результат.

SELECT * FROM phone WHERE fk_person = 1;
DELETE FROM person WHERE id = 1;
SELECT * FROM phone WHERE fk_person = 1;

Вывод: «В PostgreSQL доступ настроил через владение базой, в MySQL —
через групповую роль, в SQLite — через права на файл. Все три СУБД
проверяют ограничения целостности и поддерживают каскадное удаление.
В SQLite проверку внешних ключей включил для текущего подключения».