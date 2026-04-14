-- Database structure for PS-ACS System adapted for H2 In-Memory DB

-- Users table handles Data Owners, Cloud Server Admin, and Users (PSD/PUD)
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `username` VARCHAR(50) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `role` VARCHAR(20) NOT NULL,
  `domain_type` VARCHAR(10) DEFAULT NULL,
  `email` VARCHAR(100) NOT NULL,
  `public_key` VARCHAR(1000) DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Pre-populate the Cloud Server admin account (Requires standard INSERT for H2 safety)
MERGE INTO `users` (`id`, `username`, `password`, `role`, `email`) KEY (`username`) VALUES (1, 'admin', 'admin123', 'CLOUD_SERVER', 'admin@psacs.cloud');

-- Files table stores the encrypted data securely
CREATE TABLE IF NOT EXISTS `files` (
  `file_id` INT AUTO_INCREMENT PRIMARY KEY,
  `filename` VARCHAR(255) NOT NULL,
  `owner_id` INT NOT NULL,
  `encrypted_content` VARCHAR(100000) NOT NULL,
  `encryption_key` VARCHAR(255) NOT NULL,
  `access_policy` VARCHAR(255) NOT NULL,
  `file_hash` VARCHAR(255) DEFAULT NULL,
  `upload_date` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`owner_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
);

-- Access Requests table for users requesting to read/write files based on signature and privilege
CREATE TABLE IF NOT EXISTS `access_requests` (
  `request_id` INT AUTO_INCREMENT PRIMARY KEY,
  `file_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `access_type` VARCHAR(20) NOT NULL,
  `status` VARCHAR(20) DEFAULT 'PENDING',
  `granted_key` VARCHAR(255) DEFAULT NULL,
  `request_date` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`file_id`) REFERENCES `files`(`file_id`) ON DELETE CASCADE,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
);
