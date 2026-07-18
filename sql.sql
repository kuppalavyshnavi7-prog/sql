CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(50)
);
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    salary INT,
    dept_id INT,
    location_id INT,
    hire_date DATE,
    email VARCHAR(100),
    designation VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
INSERT INTO Departments VALUES 
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

INSERT INTO Location VALUES 
(101, 'Hyderabad'),
(102, 'Bangalore'),
(103, 'Chennai');
ALTER TABLE Employees DROP COLUMN age; -- age ippudu drop chesam
ALTER TABLE Employees CHANGE COLUMN hire_date date_of_joining DATE;

RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
DESCRIBE Employees;
SHOW TABLES;
TRUNCATE TABLE Employees;
DROP TABLE Employees;
DROP DATABASE employee;
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    salary INT,
    dept_id INT,
    location_id INT,
    hire_date DATE DEFAULT(CURRENT_DATE),
    email VARCHAR(100),
    designation VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
ALTER TABLE Employees DROP COLUMN age;
ALTER TABLE Employees CHANGE COLUMN hire_date date_of_joining DATE;
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
DESCRIBE Employees;
SHOW TABLES;