USE lab4_mysql;

CREATE TABLE job (
    id_p bigint AUTO_INCREMENT PRIMARY KEY,
    job varchar(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE person (
    id bigint AUTO_INCREMENT PRIMARY KEY,
    fio varchar(50) NOT NULL,
    gender varchar(8) COLLATE utf8mb4_bin NOT NULL
        CHECK (gender IN ('male', 'female')),
    bdate date NOT NULL CHECK (bdate BETWEEN '1900-01-01' AND '2099-12-31'),
    fk_job bigint,
    FOREIGN KEY (fk_job) REFERENCES job (id_p)
) ENGINE=InnoDB;

CREATE TABLE phone (
    id bigint AUTO_INCREMENT PRIMARY KEY,
    fk_person bigint NOT NULL,
    phone varchar(16) NOT NULL UNIQUE CHECK (REGEXP_LIKE(phone, '^[+]7[0-9]{10}$')),
    FOREIGN KEY (fk_person) REFERENCES person (id) ON DELETE CASCADE
) ENGINE=InnoDB;
