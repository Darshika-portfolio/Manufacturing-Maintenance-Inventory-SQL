-- ==========================================
-- PROJECT: Manufacturing Maintenance &
--          Inventory Management System
-- DATABASE: Manufacturing_Project
-- TOOL: MySQL Workbench
-- LANGUAGE: SQL
-- ==========================================

USE Manufacturing_Project;

-- SECTION 1: DATABASE TABLES
-- SECTION 2: SAMPLE DATA
-- SECTION 3: BASIC SQL QUERIES
-- SECTION 4: AGGREGATE FUNCTIONS
-- SECTION 5: JOINS
-- SECTION 6: GROUP BY AND HAVING
-- SECTION 7: SUBQUERIES
-- SECTION 8: ADVANCED SQL QUERIES
-- SECTION 9: UNION
-- SECTION 10: VIEWS
-- SECTION 11: SELF JOIN

-- SECTION 1: DATABASE AND TABLES

CREATE DATABASE IF NOT EXISTS Manufacturing_Project;

USE Manufacturing_Project;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE Machines (
    machine_id INT PRIMARY KEY,
    machine_name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

CREATE TABLE Spare_Parts (
    part_id INT PRIMARY KEY,
    part_name VARCHAR(100),
    stock_quantity INT,
    price DECIMAL(10,2)
);

CREATE TABLE Maintenance (
    maintenance_id INT PRIMARY KEY,
    machine_id INT,
    maintenance_date DATE,
    maintenance_type VARCHAR(50),
    cost DECIMAL(10,2),
    FOREIGN KEY (machine_id)
    REFERENCES Machines(machine_id)
);

-- SECTION 2: INSERT SAMPLE DATA

INSERT INTO Departments VALUES
(1, 'Production'),
(2, 'Maintenance'),
(3, 'Quality'),
(4, 'Assembly'),
(5, 'Packaging');

INSERT INTO Machines VALUES
(101, 'Lathe Machine', 1),
(102, 'Milling Machine', 1),
(103, 'Drilling Machine', 2),
(104, 'Grinding Machine', 3),
(105, 'CNC Machine', 1),
(106, 'Hydraulic Press', 4),
(107, 'Conveyor Belt', 5),
(108, 'Welding Machine', 4);

INSERT INTO Spare_Parts VALUES
(1, 'Bearing', 30, 500.00),
(2, 'Belt', 15, 250.00),
(3, 'Motor', 5, 4500.00),
(4, 'Gear', 10, 1200.00),
(5, 'Oil Filter', 25, 350.00),
(6, 'Pump', 8, 2500.00),
(7, 'Coupling', 12, 800.00),
(8, 'Shaft', 6, 1800.00);

INSERT INTO Maintenance VALUES
(1, 101, '2026-11-01', 'Preventive', 1500.00),
(2, 102, '2026-11-05', 'Corrective', 2500.00),
(3, 103, '2026-11-10', 'Preventive', 1000.00),
(4, 101, '2026-11-15', 'Corrective', 2000.00),
(5, 104, '2026-11-20', 'Preventive', 1200.00),
(6, 105, '2026-11-22', 'Preventive', 3000.00),
(7, 106, '2026-11-25', 'Corrective', 4500.00),
(8, 107, '2026-11-28', 'Preventive', 1800.00),
(9, 108, '2026-12-01', 'Corrective', 3500.00),
(10, 105, '2026-12-05', 'Preventive', 2200.00);

-- SECTION 3: BASIC SQL QUERIES

-- 1. Display all departments
SELECT * FROM Departments;

-- 2. Display all machines
SELECT * FROM Machines;

-- 3. Display all spare parts
SELECT * FROM Spare_Parts;

-- 4. Display all maintenance records
SELECT * FROM Maintenance;

-- 5. Display machines in Production department
SELECT *
FROM Machines
WHERE department_id = 1;

-- 6. Sort spare parts by highest price
SELECT *
FROM Spare_Parts
ORDER BY price DESC;

-- 7. Sort machines alphabetically
SELECT *
FROM Machines
ORDER BY machine_name ASC;

-- 8. Display spare parts with stock below 10
SELECT *
FROM Spare_Parts
WHERE stock_quantity < 10;

-- 9. Display maintenance records with cost above 2000
SELECT *
FROM Maintenance
WHERE cost > 2000;

-- 10. Display the first 5 machines
SELECT *
FROM Machines
LIMIT 5;

-- SECTION 4: AGGREGATE FUNCTIONS

-- 1. Total maintenance cost
SELECT SUM(cost) AS total_maintenance_cost
FROM Maintenance;

-- 2. Average maintenance cost
SELECT AVG(cost) AS average_maintenance_cost
FROM Maintenance;

-- 3. Count total machines
SELECT COUNT(*) AS total_machines
FROM Machines;

-- 4. Highest spare part price
SELECT MAX(price) AS highest_price
FROM Spare_Parts;

-- 5. Lowest spare part price
SELECT MIN(price) AS lowest_price
FROM Spare_Parts;

-- 6. Total spare parts stock
SELECT SUM(stock_quantity) AS total_stock
FROM Spare_Parts;

-- 7. Total inventory value
SELECT SUM(stock_quantity * price) AS inventory_value
FROM Spare_Parts;

-- 8. Average spare part price rounded to 2 decimals
SELECT ROUND(AVG(price), 2) AS average_price
FROM Spare_Parts;

-- SECTION 5: SQL JOINS

-- 1. Display machines with their department names
SELECT
    m.machine_name,
    d.department_name
FROM Machines m
INNER JOIN Departments d
ON m.department_id = d.department_id;

-- 2. Display all machines and their department names
SELECT
    m.machine_name,
    d.department_name
FROM Machines m
LEFT JOIN Departments d
ON m.department_id = d.department_id;

-- 3. Display maintenance records with machine names
SELECT
    m.machine_name,
    mt.maintenance_date,
    mt.maintenance_type,
    mt.cost
FROM Machines m
INNER JOIN Maintenance mt
ON m.machine_id = mt.machine_id;

-- 4. Display machine names and maintenance costs
SELECT
    m.machine_name,
    mt.cost
FROM Machines m
INNER JOIN Maintenance mt
ON m.machine_id = mt.machine_id;

-- 5. Display spare parts with their stock value
SELECT
    part_name,
    stock_quantity,
    price,
    stock_quantity * price AS stock_value
FROM Spare_Parts;

-- SECTION 6: GROUP BY AND HAVING

-- 1. Count maintenance records for each machine
SELECT
    machine_id,
    COUNT(*) AS maintenance_count
FROM Maintenance
GROUP BY machine_id;

-- 2. Calculate total maintenance cost for each machine
SELECT
    machine_id,
    SUM(cost) AS total_cost
FROM Maintenance
GROUP BY machine_id;

-- 3. Calculate average maintenance cost for each type
SELECT
    maintenance_type,
    AVG(cost) AS average_cost
FROM Maintenance
GROUP BY maintenance_type;

-- 4. Count machines in each department
SELECT
    department_id,
    COUNT(*) AS machine_count
FROM Machines
GROUP BY department_id;

-- 5. Show machines with total maintenance cost above 3000
SELECT
    machine_id,
    SUM(cost) AS total_cost
FROM Maintenance
GROUP BY machine_id
HAVING SUM(cost) > 3000;

-- 6. Count maintenance records by type
SELECT
    maintenance_type,
    COUNT(*) AS record_count
FROM Maintenance
GROUP BY maintenance_type;

-- SECTION 7: SUBQUERIES

-- 1. Find spare parts with prices above average price
SELECT *
FROM Spare_Parts
WHERE price > (
    SELECT AVG(price)
    FROM Spare_Parts
);

-- 2. Find the machine with the highest total maintenance cost
SELECT
    machine_id,
    SUM(cost) AS total_cost
FROM Maintenance
GROUP BY machine_id
HAVING SUM(cost) = (
    SELECT MAX(total_cost)
    FROM (
        SELECT SUM(cost) AS total_cost
        FROM Maintenance
        GROUP BY machine_id
    ) AS machine_costs
);

-- 3. Find the second-highest spare part price
SELECT MAX(price) AS second_highest_price
FROM Spare_Parts
WHERE price < (
    SELECT MAX(price)
    FROM Spare_Parts
);

-- 4. Find maintenance records with cost above average cost
SELECT *
FROM Maintenance
WHERE cost > (
    SELECT AVG(cost)
    FROM Maintenance
);

-- SECTION 8: ADVANCED SQL QUERIES

-- 1. Find spare parts with stock below 10
SELECT *
FROM Spare_Parts
WHERE stock_quantity < 10;

-- 2. Find maintenance costs between 2000 and 4000
SELECT *
FROM Maintenance
WHERE cost BETWEEN 2000 AND 4000;

-- 3. Find machines maintained more than once
SELECT
    machine_id,
    COUNT(*) AS maintenance_count
FROM Maintenance
GROUP BY machine_id
HAVING COUNT(*) > 1;

-- 4. Find machines in department 1 or department 3
SELECT *
FROM Machines
WHERE department_id IN (1, 3);

-- 5. Find spare parts whose names contain 'Oil'
SELECT *
FROM Spare_Parts
WHERE part_name LIKE '%Oil%';

-- 6. Display unique maintenance types
SELECT DISTINCT maintenance_type
FROM Maintenance;

-- 7. Display total maintenance cost by maintenance type
SELECT
    maintenance_type,
    SUM(cost) AS total_cost
FROM Maintenance
GROUP BY maintenance_type;

-- 8. Find the highest and lowest maintenance costs
SELECT
    MAX(cost) AS highest_cost,
    MIN(cost) AS lowest_cost
FROM Maintenance;

-- SECTION 9: UNION

-- 1. Combine machine names and spare part names
SELECT machine_name AS item_name
FROM Machines

UNION

SELECT part_name AS item_name
FROM Spare_Parts;

-- 2. Combine all machine names and spare part names,
-- including duplicates
SELECT machine_name AS item_name
FROM Machines

UNION ALL

SELECT part_name AS item_name
FROM Spare_Parts;

-- SECTION 10: VIEWS

-- 1. Create a view showing machine and department names
CREATE OR REPLACE VIEW Machine_Department_View AS
SELECT
    m.machine_name,
    d.department_name
FROM Machines m
INNER JOIN Departments d
ON m.department_id = d.department_id;

-- 2. Display the view
SELECT *
FROM Machine_Department_View;

-- 3. Create a view showing machine maintenance details
CREATE OR REPLACE VIEW Machine_Maintenance_View AS
SELECT
    m.machine_name,
    mt.maintenance_date,
    mt.maintenance_type,
    mt.cost
FROM Machines m
INNER JOIN Maintenance mt
ON m.machine_id = mt.machine_id;

-- 4. Display maintenance view
SELECT *
FROM Machine_Maintenance_View;

-- SECTION 11: SELF JOIN

-- Find pairs of machines belonging to the same department
SELECT
    A.machine_name AS machine_1,
    B.machine_name AS machine_2,
    A.department_id
FROM Machines A
INNER JOIN Machines B
ON A.department_id = B.department_id
AND A.machine_id < B.machine_id;