CREATE DATABASE firstdemo;

USE firstdemo;

-- 1.creating table
CREATE TABLE users(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
gender ENUM('Male','Female','Other'),
date_of_birth DATE,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

-- 2.see the all tables 
SELECT * FROM users

-- 3.selecting the only columns that we want
SELECT id,email FROM users;

-- 4.droping the database
DROP DATABASE firstdemo

-- 5. renaming the table name
RENAME TABLE users to customers

-- for comment line use the CTRL + ?/(key)

-- 6. Altering the table(add the new column)
ALTER TABLE users ADD COLUMN is_active BOOLEAN DEFAULT true; 

-- 7. Altering the table(drop the column)
ALTER TABLE users DROP COLUMN is_active; 

-- 8. Altering the table (Modify a Column Type or a Constraints)
ALTER TABLE users MODIFY COLUMN name VARCHAR(150);

-- 9.Altering the table (alter the sequence of the column)
-- NOTE : we have to add the name of the column with it's constraints that we 
-- have to alter
ALTER TABLE users MODIFY COLUMN email VARCHAR(100) AFTER id; 

-- 10. Alter the table (alter the sequence of the table)alter
ALTER TABLE users MODIFY COLUMN date_of_birth DATETIME FIRST;

-- 11.Inserting the values in the table
INSERT INTO users VALUES
('2005-10-17','1','akshbhimani18@gmail.com','Aksh','Male',DEFAULT);

-- 12.Inserting the values in the table with the any sequence & sub part of the column
INSERT INTO users (date_of_birth,id,email,name) VALUES
('2005-10-17','2','akshbhimani500@gmail.com','prince');

-- 13.Inserting the multiple values in the table with the any sequence & sub part of the column
INSERT INTO users (date_of_birth,id,email,name) VALUES
('2005-10-17','3','akshbhimani1500@gmail.com','prince'),
('2005-10-17','4','akshbhimani600@gmail.com','hardik');

