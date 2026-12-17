CREATE DATABASE mern_web_db;
USE mern_web_db;

CREATE TABLE departments(
    departmentid INT PRIMARY KEY AUTO_INCREMENT,
    departmentname VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(50) NOT NULL
);



CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50) NOT NULL,
    role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
    is_active BOOLEAN DEFAULT TRUE,
    departmentid INT,
    FOREIGN KEY (departmentid) REFERENCES departments(departmentid),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments VALUES(1,'IT','PUNE'),(2,'HR','PUNE'),(3,'FINANCE','NASHIK'),(4,'MARKETING','NAGPUR'),(5,'SALES','KOLAHPUR');

INSERT INTO users
(first_name, last_name, email, phone, city, role, departmentid)
VALUES
('Rahul', 'Patil', 'rahul@gmail.com', '9000000001', 'Pune', 'ADMIN', 1),
('Priya', 'Sharma', 'priya@gmail.com', '9000000002', 'Mumbai', 'STAFF', 2),
('Amit', 'Deshmukh', 'amit@gmail.com', '9000000003', 'Pune', 'STAFF', 1),
('Sneha', 'Joshi', 'sneha@gmail.com', '9000000004', 'Nashik', 'STAFF', 3),
('Rohan', 'Shinde', 'rohan@gmail.com', '9000000005', 'Mumbai', 'ADMIN', 2),
('Neha', 'Pawar', 'neha@gmail.com', '9000000006', 'Pune', 'STAFF', 1),
('Akash', 'Kadam', 'akash@gmail.com', '9000000007', 'Nagpur', 'STAFF', 4),
('Pooja', 'Jadhav', 'pooja@gmail.com', '9000000008', 'Kolhapur', 'STAFF', 5),
('Aditya', 'More', 'aditya@gmail.com', '9000000009', 'Pune', 'STAFF', 1),
('Sakshi', 'Kulkarni', 'sakshi@gmail.com', '9000000010', 'Mumbai', 'ADMIN', 2);

select * from departments;

select * from users;

select first_name,last_name,email,phone from users;

select * from users where city="Pune";

select * from users where role='STAFF' and city='Pune';

select * from users where city='Mumbai' or city='Nashik';

select * from users order by first_name;

select * from users order by id desc limit 5;

select first_name,last_name,departmentname from users inner join 
departments on users.departmentid = departments.departmentid;

select first_name,last_name,email from users inner join 
departments on users.departmentid = departments.departmentid where departmentname='IT';

select first_name,last_name,location from users inner join 
departments on users.departmentid = departments.departmentid where city='Mumbai';

select first_name,last_name,departmentname from users inner join 
departments on users.departmentid = departments.departmentid where role='ADMIN';

select first_name,last_name,city,departmentname from users inner join 
departments on users.departmentid = departments.departmentid where city='Pune';

select * from users inner join 
departments on users.departmentid = departments.departmentid order by departmentname;