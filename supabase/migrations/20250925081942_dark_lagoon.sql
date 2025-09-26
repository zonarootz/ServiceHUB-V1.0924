-- Update passwords for demo accounts
-- Password for both accounts is: password

UPDATE users SET 
    email = 'admin@techfixpro.com', 
    password = '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi' 
WHERE role = 'admin';

UPDATE users SET 
    password = '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi' 
WHERE role = 'customer';

-- Alternative: Create new users with correct passwords
-- DELETE FROM users;
-- INSERT INTO users (name, email, phone, password, role, address, is_active, email_verified_at) VALUES
-- ('Administrator', 'admin@techfixpro.com', '+6281234567890', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 'Jakarta, Indonesia', 1, NOW()),
-- ('John Customer', 'customer@test.com', '+6281234567891', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer', 'Bandung, Indonesia', 1, NOW());