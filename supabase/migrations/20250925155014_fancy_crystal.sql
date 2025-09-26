/*
  # Add system settings for database management

  1. New Settings
    - `backup_retention_days` - How long to keep backups
    - `auto_backup_enabled` - Enable automatic backups
    - `backup_schedule` - Backup schedule configuration
    - `migration_auto_run` - Auto run migrations on update

  2. Default Values
    - Set reasonable defaults for production use
*/

-- Insert system settings for database management
INSERT IGNORE INTO settings (setting_key, setting_value, setting_type, description, is_public, created_at) VALUES
('backup_retention_days', '30', 'number', 'Number of days to keep database backups', 0, NOW()),
('auto_backup_enabled', '0', 'boolean', 'Enable automatic database backups', 0, NOW()),
('backup_schedule', 'daily', 'string', 'Backup schedule: daily, weekly, monthly', 0, NOW()),
('migration_auto_run', '0', 'boolean', 'Automatically run migrations on system update', 0, NOW()),
('max_backup_files', '10', 'number', 'Maximum number of backup files to keep', 0, NOW());