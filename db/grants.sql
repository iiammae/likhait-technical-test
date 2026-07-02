-- The mysql image only grants expense_user access to the database named
-- in MYSQL_DATABASE (expense_system_development). Rails' test environment
-- needs its own database (expense_system_test), which nothing creates or
-- grants access to otherwise, so `bundle exec rspec` fails with
-- "Access denied for user 'expense_user'@'%' to database 'expense_system_test'"
-- on a fresh container. This only grants privileges - it doesn't touch any
-- tables, so it can't conflict with Rails' own migrations.
CREATE DATABASE IF NOT EXISTS expense_system_test;
GRANT ALL PRIVILEGES ON expense_system_test.* TO 'expense_user'@'%';
FLUSH PRIVILEGES;
