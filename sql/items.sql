CREATE DATABASE IF NOT EXISTS test;
USE test;
CREATE TABLE IF NOT EXISTS items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    description VARCHAR(255)
);
INSERT INTO items (title, description)
VALUES ('Laptop', 'Dell Inspiron'),
       ('Phone', 'Samsung Galaxy'),
       ('Book', 'Database Systems');
       