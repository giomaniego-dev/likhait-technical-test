-- Create database if not exists
CREATE DATABASE IF NOT EXISTS expense_system_development CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS expense_system_test CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- The MySQL image only auto-grants the app user on MYSQL_DATABASE (development),
-- so explicitly grant it access to the test database as well.
GRANT ALL PRIVILEGES ON `expense_system_test`.* TO 'expense_user'@'%';
FLUSH PRIVILEGES;

USE expense_system_development;

-- Create categories table
CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create expenses table
CREATE TABLE IF NOT EXISTS expenses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  description VARCHAR(255) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  date DATE NOT NULL,
  category_id INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT,
  INDEX idx_category_id (category_id),
  INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed categories
INSERT INTO categories (name) VALUES
  ('Food'),
  ('Transport'),
  ('Supplies'),
  ('Entertainment'),
  ('Utilities')
ON DUPLICATE KEY UPDATE name=name;

-- Seed expenses
INSERT INTO expenses (description, amount, date, category_id) VALUES
  ('Team Lunch at Italian Restaurant', 1500.50, '2024-01-15', 1),
  ('Grab to Client Meeting', 350.00, '2024-01-16', 2),
  ('Office Supplies - Pens and Paper', 450.75, '2024-01-17', 3),
  ('Team Building Dinner', 2800.00, '2024-01-18', 1),
  ('Taxi to Airport', 800.00, '2024-01-19', 2),
  ('Coffee and Snacks for Meeting', 250.25, '2024-01-20', 1),
  ('Printer Ink Cartridges', 680.00, '2024-01-21', 3),
  ('Uber for Site Visit', 420.50, '2024-01-22', 2),
  ('Client Lunch Meeting', 1850.00, '2024-01-23', 1),
  ('Office Cleaning Supplies', 320.00, '2024-01-24', 3),
  ('Team Movie Night', 1200.00, '2024-01-25', 4),
  ('Internet Bill', 2500.00, '2024-01-26', 5),
  ('Breakfast Meeting with Client', 580.00, '2024-01-27', 1),
  ('Bus Tickets for Conference', 150.00, '2024-01-28', 2),
  ('Electricity Bill', 3200.00, '2024-01-29', 5);