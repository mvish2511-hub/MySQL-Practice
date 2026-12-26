--Creating database 
CREATE DATABASE bookstore;

--To work on a database
USE bookstore;

--Creating Table
CREATE TABLE books (
    id INT(11) NOT NULL AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    isbn VARCHAR(13) NOT NULL,
    publisher VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (id)
);

--Inserting Values
INSERT INTO books (title, author, isbn, publisher, price) 
VALUES ('The Great Gatsby', 'F. Scott Fitzgerald', '9780141182636', 'Penguin Classics', 9.99);

--Displaying values
SELECT * FROM books;
