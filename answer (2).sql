-- ============================================================
-- Week 8 Assignment: MySQL Database Backup and Restore
-- NOTE: mysqldump is a command-line utility. Run these commands
-- in your system terminal, not inside the MySQL client.
-- ============================================================


-- ============================================================
-- Question 1: Creating a Complete Database Backup
-- ============================================================
mysqldump -u root -p sales > sales_backup.sql

-- Explanation:
-- mysqldump    : MySQL utility that exports a database as SQL statements
-- -u root      : connect as the MySQL user "root"
-- -p           : prompt for the password (it is not typed in the command,
--                so it never appears in the shell history)
-- sales        : the database to back up
-- >            : redirects the output into the file sales_backup.sql
-- The file holds the CREATE TABLE statements and the INSERT statements
-- for all rows, so the sales database can be rebuilt from it.
--
-- Why regular backups matter: they protect against data loss from
-- hardware failure, accidental DELETE/DROP, corruption, bugs or
-- cyberattacks. They also give a safe restore point before major
-- changes, and they let you recover with minimal downtime.


-- ============================================================
-- Question 2: Backing Up All Databases
-- ============================================================
mysqldump -u root -p --all-databases > all_databases_backup.sql

-- Explanation:
-- --all-databases : export every database on the server, not just one
-- -u root and -p  : same as in Question 1 (root user, password prompt)
-- > all_databases_backup.sql : save the output in this file
--
-- Why this matters before a migration: the new server must end up with
-- everything the old one had. Backing up all databases captures every
-- database's tables and data in one file, and with it any other
-- databases that applications depend on, so nothing is left behind.
-- It also gives you a full fallback copy if the migration fails.


-- ============================================================
-- Question 3: Data-only backup
-- (not included in the text I received; this is a provisional
-- answer based on the learning objective "data-only backups")
-- ============================================================
mysqldump -u root -p --no-create-info sales > sales_data_only_backup.sql

-- Explanation:
-- --no-create-info : leave out the CREATE TABLE statements, so the file
--                    contains only the INSERT statements (the data).
