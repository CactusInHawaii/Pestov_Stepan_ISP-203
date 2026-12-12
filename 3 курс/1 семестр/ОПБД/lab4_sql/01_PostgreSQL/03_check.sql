\set ON_ERROR_STOP on
\conninfo
\dt
\d client
\d inventory
\d rental

SELECT 'client' AS table_name, COUNT(*) AS row_count FROM client
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory
UNION ALL
SELECT 'rental', COUNT(*) FROM rental;

SELECT (SELECT COUNT(*) FROM client) + (SELECT COUNT(*) FROM inventory)
       + (SELECT COUNT(*) FROM rental) AS total_rows;

SELECT * FROM client ORDER BY client_id;
SELECT * FROM inventory ORDER BY inventory_number;
SELECT * FROM rental ORDER BY rental_id;
