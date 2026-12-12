PRAGMA foreign_keys = ON;

INSERT INTO job (job) VALUES ('Doctor');
INSERT INTO person (fio, gender, bdate, fk_job)
VALUES ('Ivan Petrov', 'male', '2000-12-12', 1);
INSERT INTO phone (fk_person, phone) VALUES (1, '+79001234567');
