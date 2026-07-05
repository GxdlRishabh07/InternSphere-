-- ============================================================
-- InternSphere - Production Upgrade V2
-- Adds: user status (restrict/activate), CASCADE fixes
-- Run this in MySQL Workbench AFTER schema.sql and exam_update.sql
-- ============================================================

USE internsphere;
SET SQL_SAFE_UPDATES = 0;

-- 1. Add account status column to users table (for soft-restrict)
SET @col_exists = (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA='internsphere' AND TABLE_NAME='users' AND COLUMN_NAME='status');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE users ADD COLUMN status ENUM(''ACTIVE'',''RESTRICTED'') DEFAULT ''ACTIVE'' AFTER role', 'SELECT ''status column already exists''');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- 2. Set all existing users to ACTIVE
UPDATE users SET status = 'ACTIVE' WHERE status IS NULL;

-- 3. Ensure exam_assignments has CASCADE on user_id for clean deletion
-- First check if the constraint exists and drop it safely
SET @fk_exists = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS 
    WHERE TABLE_SCHEMA='internsphere' AND TABLE_NAME='exam_assignments' AND CONSTRAINT_NAME='exam_assignments_ibfk_3');
SET @sql = IF(@fk_exists > 0, 'ALTER TABLE exam_assignments DROP FOREIGN KEY exam_assignments_ibfk_3', 'SELECT ''FK3 not found, skipping drop''');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Re-add with CASCADE
SET @sql = IF(@fk_exists > 0, 'ALTER TABLE exam_assignments ADD CONSTRAINT exam_assignments_ibfk_3 FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE', 'SELECT ''Skipping FK3 re-add''');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- 4. Ensure exam_attempts has CASCADE on user_id
SET @fk_exists = (SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS 
    WHERE TABLE_SCHEMA='internsphere' AND TABLE_NAME='exam_attempts' AND CONSTRAINT_NAME='exam_attempts_ibfk_1');
SET @fk_cascade = (SELECT DELETE_RULE FROM information_schema.REFERENTIAL_CONSTRAINTS 
    WHERE CONSTRAINT_SCHEMA='internsphere' AND TABLE_NAME='exam_attempts' AND CONSTRAINT_NAME='exam_attempts_ibfk_1');

-- Only modify if not already CASCADE
SET @needs_fix = IF(@fk_exists > 0 AND @fk_cascade != 'CASCADE', 1, 0);
SET @sql = IF(@needs_fix = 1, 'ALTER TABLE exam_attempts DROP FOREIGN KEY exam_attempts_ibfk_1', 'SELECT ''exam_attempts FK1 OK''');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
SET @sql = IF(@needs_fix = 1, 'ALTER TABLE exam_attempts ADD CONSTRAINT exam_attempts_ibfk_1 FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE', 'SELECT ''No change needed''');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- 5. Verify
SELECT user_id, name, email, role, status FROM users;
SELECT 'Upgrade V2 completed successfully!' AS result;

SET SQL_SAFE_UPDATES = 1;
