--Users table--

CREATE TABLE IF NOT EXITS userS (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(200) NOT NULL unique,
    password VARCHAR(200) NOT NULL ,
    token VARCHAR (250),
    cart_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--ITEM TABLE--

CREATE TABLE IF NOT EXITS items (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(200) NOT NULL,
    status VARCHAR(250),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--Cart table--

CREATE TABLE IF NOT EXITS carts (
    id INTEGER PRIMARY KEY  AUTOINCREMENt,
    user_id INTEGER NOT NULL,
    name VARCHAR(200),
    status VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--cart_items--

CREATE TABLE cart_items(
    cart_id INTEGER NOT NULL,
    item_id INTEGER NOT NULL
);

--orders table--

CREATE TABLE orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    cart_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
