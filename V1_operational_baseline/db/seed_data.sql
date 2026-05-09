-- ============================================================
-- SmartMart E-Commerce | Seed Data (Sample Rows)
-- V1 Operational Baseline
-- Use for testing queries without importing full CSV
-- ============================================================

-- Clear existing data before seeding
TRUNCATE TABLE smartmart_data;

-- Insert 20 representative sample rows
INSERT INTO smartmart_data (
    "Order ID", "Product", "Quantity Ordered", "Price Each",
    "Order Date", "Customer Shipping Address", "City Store",
    "Category", "Customer Gender", "Customer Age Range", "Discount"
) VALUES
('1001', 'Macbook Pro Laptop',       '1',  '1700.00', '2019-01-15 10:30:00', '123 Main St',       'Dallas',        'Laptop',      'Female', '26-30', '0.18'),
('1002', 'iPhone',                   '2',  '700.00',  '2019-01-16 11:00:00', '456 Oak Ave',       'New York City', 'Phone',       'Male',   '21-25', '0.21'),
('1003', 'Apple Airpods Headphones', '3',  '150.00',  '2019-01-17 09:15:00', '789 Pine Rd',       'Los Angeles',   'Headphones',  'Female', '31-40', '0.05'),
('1004', 'Google Phone',             '1',  '600.00',  '2019-01-18 14:00:00', '321 Elm St',        'San Francisco', 'Phone',       'Female', '41-50', '0.08'),
('1005', '27in 4K Gaming Monitor',   '1',  '379.99',  '2019-01-19 16:30:00', '654 Maple Dr',      'Boston',        'Monitor',     'Male',   '18-20', '0.14'),
('1006', 'ThinkPad Laptop',          '1',  '999.99',  '2019-02-01 08:45:00', '987 Cedar Ln',      'Dallas',        'Laptop',      'Female', '+50',   '0.10'),
('1007', 'Flatscreen TV',            '1',  '300.00',  '2019-02-05 13:20:00', '147 Birch Blvd',    'New York City', 'TV',          'Male',   '31-40', '0.22'),
('1008', 'Bose SoundSport Headphones','2', '99.99',   '2019-02-10 10:00:00', '258 Walnut Way',    'Los Angeles',   'Headphones',  'Female', '21-25', '0.17'),
('1009', 'USB-C Charging Cable',     '5',  '11.99',   '2019-02-14 17:00:00', '369 Spruce St',     'San Francisco', 'Cable',       'Male',   '26-30', '0.30'),
('1010', 'AA Batteries',             '10', '3.84',    '2019-02-20 09:30:00', '741 Ash Ave',       'Boston',        'Batteries',   'Female', '18-20', '0.25'),
('1011', 'Macbook Pro Laptop',       '1',  '1700.00', '2019-03-03 11:45:00', '852 Poplar Pl',     'Dallas',        'Laptop',      'Male',   '41-50', '0.15'),
('1012', 'iPhone',                   '1',  '700.00',  '2019-03-07 14:30:00', '963 Willow Way',    'New York City', 'Phone',       'Female', '26-30', '0.20'),
('1013', '34in Ultrawide Monitor',   '1',  '379.99',  '2019-03-12 10:15:00', '159 Hickory Ct',    'Los Angeles',   'Monitor',     'Male',   '+50',   '0.12'),
('1014', 'Apple Airpods Headphones', '2',  '150.00',  '2019-04-01 08:00:00', '357 Magnolia Rd',   'San Francisco', 'Headphones',  'Female', '31-40', '0.18'),
('1015', 'Google Phone',             '2',  '600.00',  '2019-04-15 15:45:00', '486 Chestnut Blvd', 'Boston',        'Phone',       'Male',   '21-25', '0.07'),
('1016', 'Washing Machine',          '1',  '600.00',  '2019-05-10 12:00:00', '624 Sycamore Dr',   'Dallas',        'Machine',     'Female', '41-50', '0.05'),
('1017', 'Dryer',                    '1',  '600.00',  '2019-06-20 09:00:00', '813 Juniper Ln',    'New York City', 'Dryer',       'Male',   '31-40', '0.10'),
('1018', '27in FHD Monitor',         '1',  '149.99',  '2019-10-05 11:30:00', '927 Redwood Rd',    'Los Angeles',   'Monitor',     'Female', '18-20', '0.22'),
('1019', 'Lightning Charging Cable', '3',  '14.95',   '2019-11-11 16:00:00', '135 Sequoia St',    'San Francisco', 'Cable',       'Male',   '26-30', '0.28'),
('1020', 'Macbook Pro Laptop',       '1',  '1700.00', '2019-12-24 20:00:00', '246 Palm Ave',      'Boston',        'Laptop',      'Female', '+50',   '0.30');

-- Verify seed data
SELECT COUNT(*) AS seeded_rows FROM smartmart_data;