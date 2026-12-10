-- RUN ONLY ON YOUR OWN LOCAL / DISPOSABLE MYSQL 8 INSTANCE.
-- This recreates demo tables and deletes their previous local contents.
CREATE DATABASE IF NOT EXISTS qa_portfolio_demo;
USE qa_portfolio_demo;

DROP TABLE IF EXISTS student_requirements;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
  student_id INT PRIMARY KEY,
  student_name VARCHAR(80) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE student_requirements (
  requirement_id INT PRIMARY KEY,
  student_id INT NOT NULL,
  requirement_name VARCHAR(100) NOT NULL,
  status VARCHAR(20) NOT NULL,
  score INT NULL,
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  CHECK (status IN ('Pending', 'In Progress', 'Completed')),
  CHECK (score IS NULL OR (score BETWEEN 0 AND 100))
);

INSERT INTO students (student_id, student_name, email, active) VALUES
  (1, 'Asha Rao', 'asha@example.test', TRUE),
  (2, 'Ravi Shah', 'ravi@example.test', TRUE),
  (3, 'Neha Patil', 'neha@example.test', FALSE);

INSERT INTO student_requirements
  (requirement_id, student_id, requirement_name, status, score) VALUES
  (101, 1, 'Orientation', 'Completed', 95),
  (102, 1, 'Profile Review', 'Pending', NULL),
  (103, 2, 'Orientation', 'Completed', 88),
  (104, 2, 'Profile Review', 'In Progress', NULL),
  (105, 3, 'Orientation', 'Pending', NULL);
