CREATE TABLE client (
    id integer PRIMARY KEY,
    full_name varchar(100) NOT NULL CHECK (length(trim(full_name)) > 0),
    phone varchar(20) NOT NULL CHECK (phone ~ '^[+]7[0-9]{10}$')
);

CREATE TABLE inventory (
    id integer PRIMARY KEY,
    name varchar(100) NOT NULL,
    type varchar(50) NOT NULL,
    item_condition varchar(50) NOT NULL,
    deposit_value numeric(10,2) NOT NULL CHECK (deposit_value >= 0)
);

CREATE TABLE rental (
    rental_id integer PRIMARY KEY,
    client_id integer NOT NULL REFERENCES client (id) ON DELETE CASCADE,
    inventory_id integer REFERENCES inventory (id) ON DELETE SET NULL,
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    return_date date NOT NULL,
    rental_amount numeric(10,2) NOT NULL CHECK (rental_amount >= 0),
    deposit_amount numeric(10,2) NOT NULL CHECK (deposit_amount >= 0),
    status text NOT NULL DEFAULT 'Открыта'
        CHECK (status IN ('Открыта', 'Закрыта', 'Просрочена')),
    CHECK (return_date >= issue_date)
);