CREATE DATABASE IF NOT EXISTS startersql;
USE startersql;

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
('Aarav', 'aarav@example.com', 'Male', '1995-05-14', 65000.00),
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


SELECT * FROM users;

UPDATE users SET salary=45000 WHERE id=1; #updation using WHERE clause

UPDATE users SET salary=45000,email='aarav@aarav.com' WHERE id=1; #updation multipe columns

-- off the safe update mode so we can modify the more data's in the table
SET SQL_SAFE_UPDATES = 0;
UPDATE users SET salary=salary+10000 WHERE salary < 60000;

-- Deletion Queries --

DELETE FROM users WHERE salary>60000 -- deletion using the where clause

-- Constrints Queries --

ALTER TABLE users ADD CONSTRAINT unique_email UNIQUE (email);

--                        name of the new column | UNIQUE | on which the operation is applied

ALTER TABLE users MODIFY COLUMN name VARCHAR(100) NOT NULL;

ALTER TABLE users ADD CONSTRAINT chk_dob CHECK (date_of_birth > '1920-01-01');

-- Total no. of entries in our row
SELECT COUNT(*) FROM users;

-- Count Operation using the WHERE clause
SELECT COUNT(*) FROM users WHERE gender='Male';

-- fetching the min , max
SELECT MIN(salary) AS min_salary , MAX(salary) AS max_salary FROM users;

-- fetching the total
SELECT SUM(salary) AS total_sum_of_salary FROM users;

-- fetching the AVERAGE 
SELECT AVG(salary) AS avg_salary FROM users;

-- fetching the AVERAGE  using the group by 
SELECT AVG(salary) AS avg_salary FROM users GROUP BY gender;

-- fetching the length of the names 
SELECT name, LENGTH(name) AS len_of_name FROM users;

-- using the LOWER 
SELECT LOWER(name) AS lower_name , LENGTH(name) AS len_of_name FROM users;

-- using the CONCAT
SELECT LOWER(name) AS lower_name , LENGTH(name) AS len_of_name , CONCAT(name,'5567') AS username FROM users;

-- using the NOW
SELECT LOWER(name) AS lower_name , LENGTH(name) AS len_of_name , CONCAT(name,'5567') AS username , NOW() AS now  FROM users;

SELECT LOWER(name) AS lower_name , LENGTH(name) AS len_of_name , CONCAT(name,'5567') AS username , YEAR(date_of_birth) AS dob  FROM users;

-- DATEDIFF function
SELECT name , DATEDIFF(CURDATE(),date_of_birth) AS days FROM users;

-- math function
SELECT salary,
ROUND(salary) AS rounded_salary ,
FLOOR(salary) AS floored_salary ,
CEIL(salary) AS cieled_salary ,
MOD(salary,2) AS moded_salary FROM users;

-- conditional functions 
SELECT name,gender, IF(gender = 'Male','YES','NO') AS is_male FROM users;

-- autocommit & rollback
SET autocommit=0;
SELECT * FROM users;
COMMIT;
DELETE FROM users WHERE id=3;
ROLLBACK; -- roleback will undo the operation till the last commit

SET autocommit=1; -- back to the autocommit mode












