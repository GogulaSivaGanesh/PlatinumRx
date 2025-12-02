CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(12,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description TEXT,
    amount DECIMAL(12,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);


INSERT INTO clinics VALUES
('cnc-01', 'XYZ Clinic', 'Mumbai', 'Maharashtra', 'India'),
('cnc-02', 'Health Plus', 'Pune', 'Maharashtra', 'India');

INSERT INTO customer VALUES
('cust-01', 'Jon Doe', '9876543210'),
('cust-02', 'Sarah Lee', '9988776655');

INSERT INTO clinic_sales VALUES
('ord-01', 'cust-01', 'cnc-01', 20000, '2021-09-23 12:03:22', 'online'),
('ord-02', 'cust-02', 'cnc-02', 15000, '2021-09-23 15:04:10', 'walkin'),
('ord-03', 'cust-01', 'cnc-02', 30000, '2021-10-01 10:00:00', 'online');

INSERT INTO expenses VALUES
('exp-01', 'cnc-01', 'supplies', 5000, '2021-09-23 07:36:48'),
('exp-02', 'cnc-02', 'cleaning', 3000, '2021-09-23 10:00:00'),
('exp-03', 'cnc-02', 'maintenance', 7000, '2021-10-01 15:00:00');
