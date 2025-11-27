CREATE DATABASE IF NOT EXISTS shift_management;
USE shift_management;

CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    role VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS shifts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    shift_name VARCHAR(100) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL
);

CREATE TABLE IF NOT EXISTS employee_shifts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    shift_id INT NOT NULL,
    shift_date DATE NOT NULL,
    CONSTRAINT fk_emp FOREIGN KEY (employee_id) REFERENCES employees(id),
    CONSTRAINT fk_shift FOREIGN KEY (shift_id) REFERENCES shifts(id)
);
