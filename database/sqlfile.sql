CREATE TABLE USERS (
    id int NOT null PRIMARY KEY AUTO_INCREMENT ,
    name VARCHAR(50) not null ,
    password text not null ,
    date_insert DATETIME DEFAULT CURRENT_TIMESTAMP
    );
CREATE TABLE CATEGORIES (
    id int NOT null PRIMARY KEY AUTO_INCREMENT ,
    name VARCHAR(50) not null ,
    DESCRIPTION TEXT ,
    USER_ID int not null  ,
    password text not null ,
    date_insert DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT FK_USER_ID Foreign Key (USER_ID) REFERENCES USERS(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
    );

    CREATE TABLE TRANSACTION ( 
    id int NOT null PRIMARY KEY AUTO_INCREMENT ,
    type ENUM("incomes","expenses") NOT NULL,
    category_id int ,
    user_id int not null,
    DATE DATETIME not null  ,
    date_insert DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_category_id
     Foreign Key (category_id) REFERENCES CATEGORIES(id)
    ON DELETE SET NULL
    ON UPDATE CASCADE,
    CONSTRAINT fk_user_id_transaction
        FOREIGN KEY (user_id) REFERENCES USERS(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE 
)


    