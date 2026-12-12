PRAGMA foreign_keys = ON;

CREATE TABLE job (
    id_p INTEGER PRIMARY KEY,
    job TEXT NOT NULL UNIQUE
);

CREATE TABLE person (
    id INTEGER PRIMARY KEY,
    fio TEXT NOT NULL,
    gender TEXT NOT NULL CHECK (gender IN ('male', 'female')),
    bdate TEXT NOT NULL CHECK (
        date(bdate, '+0 days') IS NOT NULL AND date(bdate, '+0 days') = bdate
        AND bdate BETWEEN '1900-01-01' AND '2099-12-31'
    ),
    fk_job INTEGER REFERENCES job (id_p)
);

CREATE TABLE phone (
    id INTEGER PRIMARY KEY,
    fk_person INTEGER NOT NULL REFERENCES person (id) ON DELETE CASCADE,
    phone TEXT NOT NULL UNIQUE CHECK (phone GLOB '+7[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
);
