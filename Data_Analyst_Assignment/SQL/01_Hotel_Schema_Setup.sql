-- ============================================================================
-- Hotel Management System - Schema Setup
-- ============================================================================

-- Create users table
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address VARCHAR(255)
);

-- Create bookings table
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME NOT NULL,
    room_no VARCHAR(50) NOT NULL,
    user_id VARCHAR(50) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Create items table
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    item_rate DECIMAL(10, 2) NOT NULL
);

-- Create booking_commercials table
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50) NOT NULL,
    bill_id VARCHAR(50) NOT NULL,
    bill_date DATETIME NOT NULL,
    item_id VARCHAR(50) NOT NULL,
    item_quantity DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- ============================================================================
-- Sample Data Insertion
-- ============================================================================

-- Insert sample users
INSERT INTO users (user_id, name, phone_number, mail_id, billing_address)
VALUES 
('21wrcxuy-67erfn', 'John Doe', '9700000001', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('21wrcxuy-67erfn-2', 'Jane Smith', '9700000002', 'jane.smith@example.com', 'YY, Street Z, XYZ City'),
('21wrcxuy-67erfn-3', 'Bob Johnson', '9700000003', 'bob.johnson@example.com', 'AA, Street X, PQR City'),
('21wrcxuy-67erfn-4', 'Alice Williams', '9700000004', 'alice.williams@example.com', 'BB, Street W, LMN City'),
('21wrcxuy-67erfn-5', 'Charlie Brown', '9700000005', 'charlie.brown@example.com', 'CC, Street V, UVW City');

-- Insert sample items
INSERT INTO items (item_id, item_name, item_rate)
VALUES 
('itm-a9e8-q8fu', 'Tawa Paratha', 18.00),
('itm-a07vh-aer8', 'Mix Veg', 89.00),
('itm-w978-23u4', 'Biryani', 120.00),
('itm-z123-45qw', 'Dosa', 45.00),
('itm-x456-78er', 'Samosa', 10.00),
('itm-c789-01ty', 'Chai', 20.00);

-- Insert sample bookings
INSERT INTO bookings (booking_id, booking_date, room_no, user_id)
VALUES 
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-q034-q4o', '2021-09-23 12:05:37', 'rm-bhf9-aerjn-2', '21wrcxuy-67erfn-2'),
('bk-11111-11hj', '2021-10-15 08:00:00', 'rm-bhf9-aerjn-3', '21wrcxuy-67erfn-3'),
('bk-22222-22hj', '2021-11-05 10:30:00', 'rm-bhf9-aerjn-4', '21wrcxuy-67erfn-4'),
('bk-33333-33hj', '2021-11-20 14:45:00', 'rm-bhf9-aerjn-5', '21wrcxuy-67erfn'),
('bk-44444-44hj', '2021-12-01 09:15:00', 'rm-bhf9-aerjn', '21wrcxuy-67erfn-2'),
('bk-55555-55hj', '2021-08-10 11:00:00', 'rm-bhf9-aerjn-2', '21wrcxuy-67erfn-3');

-- Insert sample booking commercials
INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity)
VALUES 
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3.0),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1.0),
('134lr-oyfo8-3qk4', 'bk-q034-q4o', 'bl-34qhd-r7h8', '2021-09-23 12:05:37', 'itm-w978-23u4', 0.5),
('q34r-1111-q34u', 'bk-11111-11hj', 'bl-1111-q341', '2021-10-15 08:10:00', 'itm-z123-45qw', 2.0),
('q34r-2222-q34u', 'bk-11111-11hj', 'bl-1111-q341', '2021-10-15 08:10:00', 'itm-x456-78er', 5.0),
('q34r-3333-q34u', 'bk-22222-22hj', 'bl-2222-q342', '2021-11-05 10:45:00', 'itm-a9e8-q8fu', 4.0),
('q34r-4444-q34u', 'bk-22222-22hj', 'bl-2222-q342', '2021-11-05 10:45:00', 'itm-a07vh-aer8', 2.0),
('q34r-5555-q34u', 'bk-22222-22hj', 'bl-2222-q342', '2021-11-05 10:45:00', 'itm-w978-23u4', 3.0),
('q34r-6666-q34u', 'bk-33333-33hj', 'bl-3333-q343', '2021-11-20 15:00:00', 'itm-c789-01ty', 10.0),
('q34r-7777-q34u', 'bk-44444-44hj', 'bl-4444-q344', '2021-12-01 09:30:00', 'itm-a9e8-q8fu', 6.0),
('q34r-8888-q34u', 'bk-55555-55hj', 'bl-5555-q345', '2021-08-10 11:15:00', 'itm-a07vh-aer8', 3.0);
