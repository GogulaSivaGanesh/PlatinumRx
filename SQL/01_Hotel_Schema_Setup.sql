CREATE DATABASE platinumrx_assignment;
USE platinumrx_assignment;

CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO users VALUES
('21wrcxuy-67erfn', 'John Doe', '97XXXXXXXX', 'john@example.com', 'ABC City'),
('98hgs72h-11abcn', 'Alex Mark', '98YYYYYYYY', 'alex@example.com', 'Delta Road');

INSERT INTO bookings VALUES
('bk-001', '2021-09-23 07:36:48', 'rm-101', '21wrcxuy-67erfn'),
('bk-002', '2021-11-15 13:22:10', 'rm-102', '98hgs72h-11abcn'),
('bk-003', '2021-11-20 10:05:43', 'rm-101', '21wrcxuy-67erfn');

INSERT INTO items VALUES
('itm-001', 'Tawa Paratha', 18),
('itm-002', 'Mix Veg', 89),
('itm-003', 'Paneer Curry', 150);

INSERT INTO booking_commercials VALUES
('bc-001', 'bk-001', 'bl-001', '2021-09-23 12:03:22', 'itm-001', 3),
('bc-002', 'bk-001', 'bl-001', '2021-09-23 12:03:22', 'itm-002', 1),

('bc-003', 'bk-002', 'bl-002', '2021-11-15 14:02:10', 'itm-003', 2),

('bc-004', 'bk-003', 'bl-003', '2021-11-20 10:30:00', 'itm-001', 5),
('bc-005', 'bk-003', 'bl-003', '2021-11-20 10:30:00', 'itm-002', 2);