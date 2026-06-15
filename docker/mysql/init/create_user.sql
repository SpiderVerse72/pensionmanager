-- Drop user first if they exist
DROP USER if exists 'pensionmanager'@'localhost';
DROP USER IF EXISTS 'pensionmanager'@'%';

-- Now create user with prop privileges
CREATE USER 'pensionmanager'@'%' IDENTIFIED BY 'Ducati1099';

GRANT ALL PRIVILEGES ON pensionmanager.* TO 'pensionmanager'@'%';

# ALTER USER 'root'@'%' IDENTIFIED WITH mysql_native_password BY 'Ducati1099';
# ALTER USER 'pensionmanager'@'%' IDENTIFIED WITH mysql_native_password BY 'Ducati1099';

FLUSH PRIVILEGES;
