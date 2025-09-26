/*
  # Create backup and migration tracking tables

  1. New Tables
    - `database_backups`
      - `id` (int, primary key, auto increment)
      - `filename` (varchar, backup filename)
      - `filepath` (varchar, full file path)
      - `size` (bigint, file size in bytes)
      - `description` (text, backup description)
      - `database_name` (varchar, database name)
      - `tables_count` (int, number of tables)
      - `created_at` (timestamp, backup creation time)
    
    - `database_migrations`
      - `id` (int, primary key, auto increment)
      - `filename` (varchar, migration filename)
      - `executed_at` (timestamp, execution time)

  2. Security
    - Add indexes for better performance
    - Use InnoDB engine for ACID compliance
*/

-- Create database_backups table
CREATE TABLE IF NOT EXISTS database_backups (
    id INT AUTO_INCREMENT PRIMARY KEY,
    filename VARCHAR(255) NOT NULL,
    filepath VARCHAR(500) NOT NULL,
    size BIGINT NOT NULL,
    description TEXT,
    database_name VARCHAR(100) NOT NULL,
    tables_count INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_created_at (created_at),
    INDEX idx_filename (filename)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create database_migrations table
CREATE TABLE IF NOT EXISTS database_migrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    filename VARCHAR(255) NOT NULL UNIQUE,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_filename (filename),
    INDEX idx_executed_at (executed_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;