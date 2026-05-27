CREATE DATABASE IF NOT EXISTS startersql;
USE startersql;

-- table no. 1
 
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    salary DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO users (name, email, gender, date_of_birth, salary) VALUES
('Ananya', 'ananya@example.com', 'Female', '1990-11-23', 72000.00),
('Raj', 'raj@example.com', 'Male', '1988-02-17', 58000.00),
('Sneha', 'sneha@example.com', 'Female', '2000-08-09', 50000.00),
('Farhan', 'farhan@example.com', 'Male', '1993-12-30', 61000.00),
('Priyanka', 'priyanka@example.com', 'Female', '1985-07-12', 84000.00),
('Aisha', 'aisha@example.com', 'Female', '1997-03-25', 56000.00),
('Aditya', 'aditya@example.com', 'Male', '1992-06-17', 69000.00),
('Meera', 'meera@example.com', 'Female', '1989-09-05', 77000.00),
('Ishaan', 'ishaan@example.com', 'Male', '2001-10-02', 45000.00),
('Tanvi', 'tanvi@example.com', 'Female', '1994-04-18', 62000.00),
('Rohan', 'rohan@example.com', 'Male', '1986-12-01', 75000.00),
('Zoya', 'zoya@example.com', 'Female', '1998-01-15', 54000.00),
('Karan', 'karan@example.com', 'Male', '1990-08-22', 68000.00),
('Nikita', 'nikita@example.com', 'Female', '1987-03-10', 71000.00),
('Manav', 'manav@example.com', 'Male', '1996-11-29', 61000.00),
('Divya', 'divya@example.com', 'Female', '1991-02-28', 57000.00),
('Harshit', 'harshit@example.com', 'Male', '1993-09-09', 65000.00),
('Ritika', 'ritika@example.com', 'Female', '1999-05-05', 52000.00),
('Imran', 'imran@example.com', 'Male', '1995-07-30', 63000.00),
('Juhi', 'juhi@example.com', 'Female', '1992-10-14', 59000.00),
('Tushar', 'tushar@example.com', 'Male', '1990-01-08', 73000.00),
('Lata', 'lata@example.com', 'Female', '1984-11-11', 78000.00),
('Yash', 'yash@example.com', 'Male', '1997-06-06', 64000.00),
('Fatima', 'fatima@example.com', 'Female', '1993-03-03', 55000.00);



CREATE TABLE user_log (
id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT,
name VARCHAR(100),
created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM users;

-- TRIGGERS in the mysql (to triggering something after some operation is occured)
DELIMITER $$

CREATE TRIGGER after_user_input AFTER INSERT ON users FOR EACH ROW
BEGIN 
INSERT INTO user_log(user_id,name) VALUES(NEW.id,NEW.name);
END $$

DELIMITER ;

INSERT INTO users (name,email,gender,date_of_birth,salary) VALUES
('rahul','rahul@rahul.com','Male','1970-06-02',90000);

-- see the changes that we made
SELECT * FROM users;
SELECT * FROM user_log;

-- droping the trigger
DROP TRIGGER IF EXISTS after_user_input;

-- show the triggers
SHOW TRIGGERS 

-- wildcard operators
SELECT * FROM users WHERE name LIKE '_ah_%';
SELECT * FROM users WHERE name LIKE 'a%';
SELECT * FROM users WHERE name LIKE '%a';

-- using the limit & offset
SELECT * FROM users ORDER BY id LIMIT 5 OFFSET 10; 
SELECT * FROM users ORDER BY id LIMIT 10 , 5;  -- same works like above the sequence has changed
-- it gives 5 result taking the 10 offset ex. 11-15

-- selecting the distinct selection only
SELECT DISTINCT gender FROM users;

-- truncate query (it removes all the data from the table but keeps the table struchured)
TRUNCATE TABLE user_log; 
SELECT * FROM user_log;

-- changing the name & type of the column in the table
ALTER TABLE users CHANGE COLUMN email email_of_employee VARCHAR(150);

-- changing data type only of the column in the table
ALTER TABLE users MODIFY COLUMN salary BIGINT;