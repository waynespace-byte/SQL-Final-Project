-- Library Management System Database 

-- CREATE DATABASE library_db;
CREATE DATABASE IF NOT EXISTS library_db;
-- use the database 
USE library_db;

-- SECTION 1: Create Tables 
CREATE TABLE IF NOT EXISTS Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE IF NOT EXISTS Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT,
    birth_year INT
);

CREATE TABLE IF NOT EXISTS Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(13) UNIQUE NOT NULL,
    publication_year INT,
    total_copies INT DEFAULT 1 NOT NULL,
    available_copies INT DEFAULT 1 NOT NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS Book_Authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    join_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE IF NOT EXISTS Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    fine_amount DECIMAL(10, 2) DEFAULT 0.00,
    status ENUM('Active', 'Returned', 'Overdue') DEFAULT 'Active' NOT NULL,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    UNIQUE KEY unique_active_loan (book_id, member_id, status)
);

-- SECTION 2: Insert Sample Data 

-- Insert into Categories 
INSERT IGNORE INTO Categories (name, description) VALUES 
('Fiction', 'Fictional stories and novels'),
('Non-Fiction', 'Biographies, history, and factual books');

-- Insert into Authors
INSERT IGNORE INTO Authors (name, bio, birth_year) VALUES 
('J.K. Rowling', 'Author of Harry Potter series', 1965),
('Stephen King', 'Horror and suspense writer', 1947);

-- Insert into Books 
INSERT IGNORE INTO Books (title, isbn, publication_year, total_copies, available_copies, category_id) VALUES 
('Harry Potter and the Philosopher''s Stone', '9780747532699', 1997, 5, 3, 1),
('The Shining', '9780385121675', 1977, 3, 2, 1);

-- Insert into Book_Authors 
INSERT IGNORE INTO Book_Authors (book_id, author_id) VALUES 
(1, 1),
(2, 2);

-- Insert into Members 
INSERT IGNORE INTO Members (name, email, phone, address, join_date, is_active) VALUES 
('John Masine', 'johnmasinde@gmail.com', '123-456-7890', '123 Main St', '2023-01-15', TRUE),
('Jane Smith', 'janesmith@gmail.com', '098-765-4321', '456 Oak Ave', '2023-02-20', TRUE);

-- Insert into Loans 
INSERT IGNORE INTO Loans (book_id, member_id, loan_date, due_date, status, return_date) VALUES 
(1, 1, '2023-10-01', '2023-10-15', 'Active', NULL),
(2, 2, '2023-10-05', '2023-10-19', 'Returned', '2023-10-18');

