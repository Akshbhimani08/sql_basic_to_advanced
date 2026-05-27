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


SELECT * FROM users;

-- creating the indexes
CREATE INDEX idx_email ON users(email)

-- showing the indexes that have we made
SHOW INDEXES FROM users

-- what id does ? it does the searching query fast for the tables using the indexes
-- let's see proof
SELECT * FROM users WHERE email='fatima@example.com';

-- can make the multi-column index 
CREATE INDEX idx_gender_salary ON users(gender,salary); 
-- what id does ? it does the searching query fast for the tables using the indexes
-- let's see proof
SELECT * FROM users WHERE gender='Female' AND email='fatima@example.com';

-- droping the indexes
DROP INDEX idx_gender_salary ON users


-- now we are seeing the sub-query

-- example-1 :
SELECT AVG(salary) FROM users;
SELECT * FROM users WHERE salary > (SELECT AVG(salary) FROM users);

-- example-2 :
SELECT id,name,reffered_by_id,salary FROM users WHERE reffered_by_id IN 
(SELECT reffered_by_id FROM users WHERE salary > (SELECT AVG(salary) FROM users));


-- GROUP BY queries
SELECT gender,AVG(salary) AS average_salary FROM users GROUP BY gender;

-- GROUP BY with count
SELECT gender,AVG(salary) AS average_salary, COUNT(*) AS number_count_per_grp FROM users GROUP BY gender;

-- where after the grouping does not works 
SELECT gender,AVG(salary) AS average_salary, COUNT(*) AS number_count_per_grp FROM users 
GROUP BY gender WHERE AVG(salary)>61000;

-- where before the grouping works 
SELECT gender,AVG(salary) AS average_salary, COUNT(*) AS number_count_per_grp FROM users WHERE 
id < 10000 GROUP BY gender;


-- if you have to use the where then we have to use the HAVING clause after the group by 
SELECT gender,AVG(salary) AS average_salary, COUNT(*) AS number_count_per_grp FROM users WHERE 
id < 10000 GROUP BY gender HAVING number_count_per_grp > 11 ;

-- roll up query (ROLL UP is weighted avg. for the other column & sum of total in count column)
SELECT gender,AVG(salary) AS average_salary, COUNT(*) AS number_count_per_grp FROM users WHERE 
id < 10000 GROUP BY gender WITH ROLLUP HAVING AVG(salary)>61000;






 