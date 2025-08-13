-- Example SQL file for testing the import script
-- This file contains sample data and structure

-- Create a test table
CREATE TABLE IF NOT EXISTS `test_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample data
INSERT INTO `test_users` (`name`, `email`) VALUES
('John Doe', 'john@example.com'),
('Jane Smith', 'jane@example.com'),
('Bob Johnson', 'bob@example.com'),
('Alice Brown', 'alice@example.com'),
('Charlie Wilson', 'charlie@example.com');

-- Create another test table
CREATE TABLE IF NOT EXISTS `test_products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample product data
INSERT INTO `test_products` (`name`, `price`, `description`) VALUES
('Laptop', 999.99, 'High-performance laptop'),
('Mouse', 29.99, 'Wireless mouse'),
('Keyboard', 89.99, 'Mechanical keyboard'),
('Monitor', 299.99, '27-inch 4K monitor'),
('Headphones', 199.99, 'Noise-cancelling headphones');

-- Add some indexes for better performance
CREATE INDEX `idx_users_email` ON `test_users` (`email`);
CREATE INDEX `idx_products_price` ON `test_products` (`price`); 