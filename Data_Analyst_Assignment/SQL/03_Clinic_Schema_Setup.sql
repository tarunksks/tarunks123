-- ============================================================================
-- Clinic Management System - Schema Setup
-- ============================================================================

-- Create clinics table
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

-- Create customer table
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    mobile VARCHAR(20)
);

-- Create clinic_sales table
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50) NOT NULL,
    cid VARCHAR(50) NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    datetime DATETIME NOT NULL,
    sales_channel VARCHAR(50) NOT NULL,
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Create expenses table
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    amount DECIMAL(12, 2) NOT NULL,
    datetime DATETIME NOT NULL,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- ============================================================================
-- Sample Data Insertion
-- ============================================================================

-- Insert sample clinics
INSERT INTO clinics (cid, clinic_name, city, state, country)
VALUES 
('cnc-0100001', 'XYZ Clinic', 'New York', 'NY', 'USA'),
('cnc-0100002', 'ABC Hospital', 'Los Angeles', 'CA', 'USA'),
('cnc-0100003', 'Health Center', 'Chicago', 'IL', 'USA'),
('cnc-0100004', 'Care Plus', 'Houston', 'TX', 'USA'),
('cnc-0100005', 'Wellness Clinic', 'Phoenix', 'AZ', 'USA'),
('cnc-0100006', 'MediCare', 'New York', 'NY', 'USA'),
('cnc-0100007', 'City Hospital', 'Los Angeles', 'CA', 'USA');

-- Insert sample customers
INSERT INTO customer (uid, name, mobile)
VALUES 
('bk-09f3e-95hj', 'Jon Doe', '9700000001'),
('bk-09f3e-95hj-2', 'Sarah Wilson', '9700000002'),
('bk-09f3e-95hj-3', 'Michael Brown', '9700000003'),
('bk-09f3e-95hj-4', 'Emily Davis', '9700000004'),
('bk-09f3e-95hj-5', 'James Miller', '9700000005'),
('bk-09f3e-95hj-6', 'Jessica Anderson', '9700000006'),
('bk-09f3e-95hj-7', 'Robert Taylor', '9700000007'),
('bk-09f3e-95hj-8', 'Laura Thomas', '9700000008'),
('bk-09f3e-95hj-9', 'David Jackson', '9700000009'),
('bk-09f3e-95hj-10', 'Maria Garcia', '9700000010');

-- Insert sample clinic sales (2021 data)
INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel)
VALUES 
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999.00, '2021-09-23 12:03:22', 'sodat'),
('ord-00100-00101', 'bk-09f3e-95hj-2', 'cnc-0100002', 15000.00, '2021-09-24 10:30:00', 'walk-in'),
('ord-00100-00102', 'bk-09f3e-95hj-3', 'cnc-0100001', 32000.00, '2021-10-05 14:15:00', 'online'),
('ord-00100-00103', 'bk-09f3e-95hj-4', 'cnc-0100003', 18500.00, '2021-10-12 09:45:00', 'sodat'),
('ord-00100-00104', 'bk-09f3e-95hj-5', 'cnc-0100002', 22000.00, '2021-11-01 11:20:00', 'walk-in'),
('ord-00100-00105', 'bk-09f3e-95hj-6', 'cnc-0100005', 28000.00, '2021-11-10 13:00:00', 'online'),
('ord-00100-00106', 'bk-09f3e-95hj-7', 'cnc-0100001', 35000.00, '2021-11-15 15:30:00', 'sodat'),
('ord-00100-00107', 'bk-09f3e-95hj-8', 'cnc-0100004', 19000.00, '2021-12-02 08:50:00', 'walk-in'),
('ord-00100-00108', 'bk-09f3e-95hj-9', 'cnc-0100006', 26000.00, '2021-12-10 16:20:00', 'online'),
('ord-00100-00109', 'bk-09f3e-95hj-10', 'cnc-0100003', 41000.00, '2021-12-20 12:45:00', 'sodat'),
('ord-00100-00110', 'bk-09f3e-95hj', 'cnc-0100002', 27000.00, '2021-08-15 10:00:00', 'walk-in'),
('ord-00100-00111', 'bk-09f3e-95hj-2', 'cnc-0100007', 31000.00, '2021-08-25 14:30:00', 'online'),
('ord-00100-00112', 'bk-09f3e-95hj-3', 'cnc-0100004', 23000.00, '2021-09-05 11:15:00', 'sodat'),
('ord-00100-00113', 'bk-09f3e-95hj-4', 'cnc-0100005', 29000.00, '2021-09-18 09:40:00', 'walk-in'),
('ord-00100-00114', 'bk-09f3e-95hj-5', 'cnc-0100001', 33000.00, '2021-10-22 13:25:00', 'online');

-- Insert sample expenses (2021 data)
INSERT INTO expenses (eid, cid, description, amount, datetime)
VALUES 
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557.00, '2021-09-23 07:36:48'),
('exp-0100-00101', 'cnc-0100001', 'medical equipment', 2500.00, '2021-09-24 08:00:00'),
('exp-0100-00102', 'cnc-0100002', 'utilities', 1200.00, '2021-09-25 09:30:00'),
('exp-0100-00103', 'cnc-0100003', 'staff salaries', 5000.00, '2021-10-01 10:00:00'),
('exp-0100-00104', 'cnc-0100001', 'medicines', 3000.00, '2021-10-05 11:15:00'),
('exp-0100-00105', 'cnc-0100002', 'rent', 4000.00, '2021-10-15 08:45:00'),
('exp-0100-00106', 'cnc-0100003', 'supplies', 800.00, '2021-10-20 14:20:00'),
('exp-0100-00107', 'cnc-0100004', 'utilities', 900.00, '2021-11-01 09:00:00'),
('exp-0100-00108', 'cnc-0100005', 'staff salaries', 4500.00, '2021-11-05 10:30:00'),
('exp-0100-00109', 'cnc-0100001', 'cleaning supplies', 600.00, '2021-11-10 15:45:00'),
('exp-0100-00110', 'cnc-0100006', 'medicines', 2800.00, '2021-11-15 11:00:00'),
('exp-0100-00111', 'cnc-0100007', 'equipment maintenance', 1500.00, '2021-11-20 13:30:00'),
('exp-0100-00112', 'cnc-0100002', 'staff training', 2000.00, '2021-12-01 09:15:00'),
('exp-0100-00113', 'cnc-0100003', 'utilities', 950.00, '2021-12-05 10:45:00'),
('exp-0100-00114', 'cnc-0100001', 'medical supplies', 1800.00, '2021-12-10 14:00:00');
