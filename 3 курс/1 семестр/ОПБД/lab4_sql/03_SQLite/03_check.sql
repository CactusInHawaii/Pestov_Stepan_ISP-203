PRAGMA foreign_keys = ON;
PRAGMA foreign_keys;
PRAGMA foreign_key_check;
PRAGMA integrity_check;

SELECT name, sql
FROM sqlite_schema
WHERE type = 'table'
ORDER BY name;

SELECT 'job' AS table_name, COUNT(*) AS row_count FROM job
UNION ALL
SELECT 'person', COUNT(*) FROM person
UNION ALL
SELECT 'phone', COUNT(*) FROM phone;

SELECT * FROM job;
SELECT * FROM person;
SELECT * FROM phone;
