CREATE DATABASE IF NOT EXISTS hrm_system;
USE hrm_system;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'Admin'
);

CREATE TABLE IF NOT EXISTS departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    status VARCHAR(50) DEFAULT 'Active'
);

-- Insert demo data
INSERT IGNORE INTO users (email, password, role) VALUES ('admin@hrm.com', '1234', 'Admin');

INSERT IGNORE INTO departments (name) VALUES ('IT'), ('HR'), ('Finance'), ('Marketing'), ('Sales');

INSERT IGNORE INTO employees (name, email, department, position, status) VALUES 
('Kanishka Perera', 'kanishka@email.com', 'IT', 'Developer', 'Active'),
('Nimal Silva', 'nimal@email.com', 'HR', 'Manager', 'Active'),
('Sarah Connor', 'sarah@email.com', 'Sales', 'Executive', 'Active'),
('John Doe', 'john@email.com', 'IT', 'SysAdmin', 'On Leave'),
('Jane Smith', 'jane@email.com', 'Finance', 'Analyst', 'Active');

CREATE TABLE IF NOT EXISTS attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    record_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    UNIQUE KEY unique_attendance (employee_id, record_date)
);

CREATE TABLE IF NOT EXISTS notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    message VARCHAR(255) NOT NULL,
    type VARCHAR(50) DEFAULT 'info',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

