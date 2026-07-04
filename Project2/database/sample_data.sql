INSERT INTO Brands (ID, Name) VALUES
(1, 'Hyundai'), (2, 'Kia'), (3, 'Tesla'), (4, 'BMW'), (5, 'Mercedes-Benz'),
(6, 'Audi'), (7, 'Ford'), (8, 'Toyota'), (9, 'Porsche'), (10, 'Chevrolet');

INSERT INTO Customers (Customer_ID, Name, Phone_Number, Gender, Anuual_Income) VALUES
(101, 'James Smith', '010-1111-2222', 'Male', 85000),
(102, 'Mary Johnson', '010-2222-3333', 'Female', 120000),
(103, 'John Williams', '010-3333-4444', 'Male', 45000),
(104, 'Patricia Brown', '010-4444-5555', 'Female', 95000),
(105, 'Robert Jones', '010-5555-6666', 'Male', 60000),
(106, 'Jennifer Miller', '010-6666-7777', 'Female', 150000),
(107, 'Michael Davis', '010-7777-8888', 'Male', 30000),
(108, 'Elizabeth Garcia', '010-8888-9999', 'Female', 78000),
(109, 'William Rodriguez', '010-9999-0000', 'Male', 110000),
(110, 'Linda Wilson', '010-1234-5678', 'Female', 52000);

INSERT INTO Dealers (Dealer_ID, Name, Address) VALUES
(1, 'Seoul Central Dealership', 'Seoul Gangnam-gu 123'),
(2, 'Busan Harbor Motors', 'Busan Haeundae-gu 456'),
(3, 'Incheon Airport Auto', 'Incheon Jung-gu 789'),
(4, 'Daegu Premium Cars', 'Daegu Suseong-gu 101'),
(5, 'Daejeon Techno Dealership', 'Daejeon Yuseong-gu 202'),
(6, 'Gwangju Bitgoeul Motors', 'Gwangju Seo-gu 303'),
(7, 'Ulsan Industry Auto', 'Ulsan Nam-gu 404'),
(8, 'Suwon Samsung Road Cars', 'Suwon Paldal-gu 505'),
(9, 'Seongnam Pangyo Electric', 'Seongnam Bundang-gu 606'),
(10, 'Goyang Ilsan Lake Motors', 'Goyang Ilsandong-gu 707');

INSERT INTO Vehicle_Option (ID, Option_Type, Option_Name, Price) VALUES
(1, 'Safety', 'Autonomous Driving Package', 5000),
(2, 'Performance', 'Dual Motor AWD Upgrade', 4000),
(3, 'Interior', 'Premium Nappa Leather Seats', 2000),
(4, 'Exterior', '20-inch Sport Wheels', 1500),
(5, 'Audio', 'Burmester Surround Sound System', 2500),
(6, 'Safety', 'Surround View Monitor System', 1000),
(7, 'Convenience', 'Panoramic Sunroof', 1800),
(8, 'Performance', 'Carbon Ceramic Brake Kit', 8000),
(9, 'Interior', 'Heated & Ventilated Steering Wheel', 500),
(10, 'Safety', 'Head-Up Display (HUD)', 1200);

INSERT INTO Parts_Catalog (Catalog) VALUES
(1001), (1002), (1003), (1004), (1005), (1006), (1007), (1008), (1009), (1010);

INSERT INTO Suppliers (ID, Name, Contact_Information) VALUES
(1, 'Bosch Global Parts', 'info@bosch.com'),
(2, 'Hyundai Mobis', 'support@mobis.co.kr'),
(3, 'Continental AG', 'contact@continental.com'),
(4, 'Denso Corporation', 'sales@denso.com'),
(5, 'Mando Corp', 'mando_help@mando.com'),
(6, 'Brembo Brakes', 'race@brembo.it'),
(7, 'Michelin Tires', 'tire@michelin.com'),
(8, 'LG Energy Solution', 'battery@lgensol.com'),
(9, 'Panasonic Automotive', 'panasonic_parts@panasonic.com'),
(10, 'Samsung SDI', 'sdi_client@samsung.com');

INSERT INTO Manufacture_Location (Name, Location) VALUES
( 'Ulsan Plant 1', 'Ulsan, South Korea' ),
( 'Ulsan Plant 2', 'Ulsan, South Korea' ),
( 'Sohari Plant', 'Gwangmyeong, South Korea' ),
( 'Giga Shanghai', 'Shanghai, China' ),
( 'Giga Berlin', 'Berlin, Germany' ),
( 'Munich Main Factory', 'Munich, Germany' ),
( 'Stuttgart Plant', 'Stuttgart, Germany' ),
( 'Detroit Assembly', 'Michigan, USA' ),
( 'Toyota City Factory', 'Aichi, Japan' ),
( 'Texas Gigafactory', 'Austin, Texas, USA' );

INSERT INTO Model (ID, Name, Year, Body_Style, Base_Price, Brand_ID) VALUES
(1, 'Grandeur', 2024, 'Sedan', 35000, 1),
(2, 'Palisade', 2024, 'SUV', 42000, 1),
(3, 'G80', 2025, 'Sedan', 55000, 1),
(4, 'Model 3', 2023, 'Sedan', 40000, 3),
(5, 'Model Y', 2024, 'SUV', 48000, 3),
(6, '3 Series', 2024, 'Sedan', 45000, 4),
(7, 'X5', 2025, 'SUV', 75000, 4),
(8, 'E-Class', 2024, 'Sedan', 68000, 5),
(9, '911 Carrera', 2024, 'Convertible', 120000, 9),
(10, 'Mustang', 2023, 'Convertible', 38000, 7);

INSERT INTO Manufacture_Plant (ID, Name) VALUES
(1, 'Ulsan Plant 1'),
(2, 'Ulsan Plant 2'),
(3, 'Sohari Plant'),
(4, 'Giga Shanghai'),
(5, 'Giga Berlin'),
(6, 'Munich Main Factory'),
(7, 'Stuttgart Plant'),
(8, 'Detroit Assembly'),
(9, 'Toyota City Factory'),
(10, 'Texas Gigafactory');

INSERT INTO Supplier_Plant (ID, Name) VALUES
(1, 'Ulsan Plant 1'),
(2, 'Ulsan Plant 2'),
(3, 'Sohari Plant'),
(4, 'Giga Shanghai'),
(5, 'Giga Berlin'),
(6, 'Munich Main Factory'),
(7, 'Stuttgart Plant'),
(8, 'Detroit Assembly'),
(9, 'Toyota City Factory'),
(10, 'Texas Gigafactory');

INSERT INTO Available (Option_ID, Model_ID) VALUES
(1, 4), (1, 5), (2, 4), (2, 5), (3, 1), (3, 3), (3, 8), (4, 9), (5, 8), (7, 2);

INSERT INTO Required (ID, Catalog) VALUES
(1, 1001), (2, 1002), (3, 1003), (4, 1004), (5, 1005), (6, 1006), (7, 1007), (8, 1008), (9, 1009), (10, 1010);

INSERT INTO Composed (ID, Catalog) VALUES
(1, 1004), (2, 1005), (3, 1001), (4, 1007), (5, 1003), (6, 1002), (7, 1006), (8, 1009), (9, 1008), (10, 1010);

INSERT INTO Supply_Catalog (ID, Catalog) VALUES
(1, 1001), (2, 1002), (3, 1003), (4, 1004), (5, 1005), (6, 1006), (7, 1007), (8, 1008), (9, 1009), (10, 1010);

INSERT INTO Company_Catalog (ID, Catalog) VALUES
(1, 1001), (2, 1002), (3, 1003), (4, 1004), (5, 1005), (6, 1006), (7, 1007), (8, 1008), (9, 1009), (10, 1010);

INSERT INTO Vehicle (VIN, Manufacturing_Date, Current_Status, Model_ID, Manufacture_Plant_ID) VALUES
('1HGYD2H85HE000001', '2023-05-15', 'Sold', 1, 1),
('1HGYD2H85HE000002', '2023-08-20', 'Sold', 2, 2),
('1HGYD2H85HE000003', '2024-01-10', 'Sold', 3, 1),
('5YJ3E1EAXNF000004', '2024-06-01', 'In Stock', 4, 4),
('5YJ3E1EAXNF000005', '2024-11-22', 'Sold', 5, 10),
('WBA83AW0XNF000006', '2025-02-14', 'In Stock', 6, 6),
('WBA83AW0XNF000007', '2025-04-05', 'Sold', 7, 6),
('WDD212HF8FA000008', '2025-09-18', 'Sold', 8, 7),
('WP0AB2A9XLS000009', '2026-01-05', 'In Stock', 9, 7),
('1FA6P8CFX55000010', '2026-03-20', 'In Stock', 10, 8);

INSERT INTO Inventory (VIN, Dealer_ID, Added_Date) VALUES
('1HGYD2H85HE000001', 1, '2023-05-20'),
('1HGYD2H85HE000002', 2, '2023-08-25'),
('1HGYD2H85HE000003', 1, '2024-01-15'),
('5YJ3E1EAXNF000004', 9, '2024-06-05'),
('5YJ3E1EAXNF000005', 9, '2024-11-28'),
('WBA83AW0XNF000006', 4, '2025-02-20'),
('WBA83AW0XNF000007', 4, '2025-04-10'),
('WDD212HF8FA000008', 5, '2025-09-25'),
('WP0AB2A9XLS000009', 10, '2026-01-10'),
('1FA6P8CFX55000010', 7, '2026-03-25');

INSERT INTO Sale_Transactions (Transaction_ID, Dealer_ID, VIN, Payment_Method, Year, Month, Week, Customer_ID) VALUES
(10001, 1, '1HGYD2H85HE000001', 'Cash', 2023, 6, 23, 101),
(10002, 2, '1HGYD2H85HE000002', 'Finance', 2023, 9, 37, 102),
(10003, 1, '1HGYD2H85HE000003', 'Finance', 2024, 2, 7, 103),
(10004, 9, '5YJ3E1EAXNF000005', 'Cash', 2024, 12, 49, 106),
(10005, 4, 'WBA83AW0XNF000007', 'Finance', 2025, 5, 19, 104),
(10006, 5, 'WDD212HF8FA000008', 'Credit', 2025, 10, 41, 105),
(10007, 1, '1HGYD2H85HE000001', 'Cash', 2023, 6, 23, 108),
(10008, 2, '1HGYD2H85HE000002', 'Finance', 2023, 9, 37, 109),
(10009, 4, 'WBA83AW0XNF000007', 'Credit', 2025, 5, 19, 110),
(10010, 5, 'WDD212HF8FA000008', 'Cash', 2025, 10, 41, 107);

INSERT INTO Sale_Price (Dealer_ID, VIN, Sale_Price) VALUES
(1, '1HGYD2H85HE000001', 37000),
(2, '1HGYD2H85HE000002', 45000),
(1, '1HGYD2H85HE000003', 58000),
(9, '5YJ3E1EAXNF000005', 52000),
(4, 'WBA83AW0XNF000007', 78000),
(5, 'WDD212HF8FA000008', 71000),
(3, '5YJ3E1EAXNF000004', 41500),
(6, 'WBA83AW0XNF000006', 46000),
(10, 'WP0AB2A9XLS000009', 125000),
(7, '1FA6P8CFX55000010', 39500);

INSERT INTO Equipped (VIN, ID) VALUES
('1HGYD2H85HE000001', 3), ('1HGYD2H85HE000002', 7), ('1HGYD2H85HE000003', 3), 
('5YJ3E1EAXNF000005', 1), ('5YJ3E1EAXNF000005', 2), ('WBA83AW0XNF000007', 4), 
('WDD212HF8FA000008', 5), ('WDD212HF8FA000008', 10), ('WP0AB2A9XLS000009', 8), 
('1FA6P8CFX55000010', 4);

INSERT INTO Physical_Manufacture (VIN, Manufacture_Plant_ID) VALUES
('1HGYD2H85HE000001', 1), ('1HGYD2H85HE000002', 2), ('1HGYD2H85HE000003', 1),
('5YJ3E1EAXNF000004', 4), ('5YJ3E1EAXNF000005', 10), ('WBA83AW0XNF000006', 6),
('WBA83AW0XNF000007', 6), ('WDD212HF8FA000008', 7), ('WP0AB2A9XLS000009', 7),
('1FA6P8CFX55000010', 8);

INSERT INTO Physical_Parts (Serial_Number, Manufacturing_Date, Catalog, VIN) VALUES
('SN-ENGINE-001', '2023-05-01', 1001, '1HGYD2H85HE000001'),
('SN-GEAR-002', '2023-08-01', 1002, '1HGYD2H85HE000002'),
('SN-CHASSIS-003', '2024-01-01', 1003, '1HGYD2H85HE000003'),
('SN-BATTERY-004', '2024-05-20', 1004, '5YJ3E1EAXNF000004'),
('SN-BATTERY-005', '2024-11-10', 1004, '5YJ3E1EAXNF000005'),
('SN-MOTOR-006', '2025-02-01', 1006, 'WBA83AW0XNF000006'),
('SN-MOTOR-007', '2025-03-25', 1006, 'WBA83AW0XNF000007'),
('SN-BRAKE-008', '2025-09-10', 1008, 'WDD212HF8FA000008'),
('SN-ECU-009', '2025-12-25', 1009, 'WP0AB2A9XLS000009'),
('SN-EXHAUST-010', '2026-03-10', 1010, '1FA6P8CFX55000010');

INSERT INTO Plant_made (Serial_Number, ID) VALUES
('SN-ENGINE-001', 1), ('SN-GEAR-002', 2), ('SN-CHASSIS-003', 1),
('SN-BATTERY-004', 4), ('SN-BATTERY-005', 10), ('SN-MOTOR-006', 6),
('SN-MOTOR-007', 6), ('SN-BRAKE-008', 7), ('SN-ECU-009', 7),
('SN-EXHAUST-010', 8);

INSERT INTO Supplier_made (Serial_Number, ID) VALUES
('SN-ENGINE-001', 1), ('SN-GEAR-002', 2), ('SN-CHASSIS-003', 5),
('SN-BATTERY-004', 8), ('SN-BATTERY-005', 8), ('SN-MOTOR-006', 3),
('SN-MOTOR-007', 3), ('SN-BRAKE-008', 6), ('SN-ECU-009', 9),
('SN-EXHAUST-010', 4);

INSERT INTO Supplier_Registry (Name, Location, Suppliers_ID) VALUES
('Ulsan Plant 1', 'Ulsan, South Korea', 2),
('Ulsan Plant 2', 'Ulsan, South Korea', 5),
('Sohari Plant', 'Gwangmyeong, South Korea', 2),
('Giga Shanghai', 'Shanghai, China', 8),
('Giga Berlin', 'Berlin, Germany', 3),
('Munich Main Factory', 'Munich, Germany', 1),
('Stuttgart Plant', 'Stuttgart, Germany', 6),
('Detroit Assembly', 'Michigan, USA', 4),
('Toyota City Factory', 'Aichi, Japan', 4),
('Texas Gigafactory', 'Austin, Texas, USA', 10);