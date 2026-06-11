-- Employee Details Table

CREATE TABLE staff (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Procedure to Insert Employee

DELIMITER //

CREATE PROCEDURE AddStaff(
    IN p_id INT,
    IN p_name VARCHAR(50),
    IN p_salary DECIMAL(10,2)
)
BEGIN
    INSERT INTO staff VALUES (p_id, p_name, p_salary);
END //

DELIMITER ;

-- Procedure to Update Salary

DELIMITER //

CREATE PROCEDURE UpdateStaffSalary(
    IN p_id INT,
    IN p_salary DECIMAL(10,2)
)
BEGIN
    UPDATE staff
    SET salary = p_salary
    WHERE id = p_id;
END //

DELIMITER ;

-- Inventory Table

CREATE TABLE inventory (
    pid INT PRIMARY KEY,
    product_name VARCHAR(50),
    stock INT
);

-- Purchase Table

CREATE TABLE purchase (
    oid INT PRIMARY KEY,
    pid INT,
    qty INT
);

-- Trigger to Reduce Stock After Purchase

DELIMITER //

CREATE TRIGGER trg_reduce_stock
AFTER INSERT ON purchase
FOR EACH ROW
BEGIN
    UPDATE inventory
    SET stock = stock - NEW.qty
    WHERE pid = NEW.pid;
END //

DELIMITER ;

-- Account Table

CREATE TABLE account (
    id INT PRIMARY KEY,
    username VARCHAR(50),
    role VARCHAR(20)
);

-- Trigger to Prevent Deleting Last Admin

DELIMITER //

CREATE TRIGGER trg_keep_admin
BEFORE DELETE ON account
FOR EACH ROW
BEGIN
    IF OLD.role = 'Admin'
       AND (SELECT COUNT(*) FROM account WHERE role = 'Admin') = 1
    THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete last admin';
    END IF;
END //

DELIMITER ;

-- Procedure to Fetch All Employees

DELIMITER //

CREATE PROCEDURE ShowStaff()
BEGIN
    SELECT * FROM staff;
END //

DELIMITER ;

-- Sample Data and Procedure Calls

CALL AddStaff(1, 'Ravi', 50000);
CALL AddStaff(2, 'Priya', 60000);

CALL UpdateStaffSalary(1, 55000);

CALL ShowStaff();

-- Drop Procedures

DROP PROCEDURE IF EXISTS AddStaff;
DROP PROCEDURE IF EXISTS UpdateStaffSalary;
DROP PROCEDURE IF EXISTS ShowStaff;

-- Drop Triggers

DROP TRIGGER IF EXISTS trg_reduce_stock;
DROP TRIGGER IF EXISTS trg_keep_admin;