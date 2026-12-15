CREATE DATABASE IF NOT EXISTS collegio_samz_db;
USE collegio_samz_db;

CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(30) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    class_name VARCHAR(50),
    academic_year VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS administrators (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT IGNORE INTO students
    (student_id, first_name, last_name, gender, date_of_birth, email, phone, class_name, academic_year)
VALUES
    ('SAM-2026-001', 'Amina', 'Diallo', 'Female', '2008-04-12', 'amina.diallo@samz.edu', '+220 701 2345', 'SS 2A', '2026/2027'),
    ('SAM-2026-014', 'Lamin', 'Jallow', 'Male', '2007-09-23', 'lamin.jallow@samz.edu', '+220 389 1120', 'SS 3B', '2026/2027'),
    ('SAM-2026-032', 'Fatou', 'Njie', 'Female', '2009-01-08', 'fatou.njie@samz.edu', '+220 552 7731', 'SS 1C', '2026/2027');
