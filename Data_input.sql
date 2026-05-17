-- USE your database
USE CarParkingDB;

-- 1. Populate FeeStructure (4 rows)
INSERT INTO FeeStructure (SlotType, RatePerHour, MinCharge) VALUES 
('standard', 50.00, 50.00), ('VIP', 150.00, 100.00), 
('reserved', 100.00, 100.00), ('disabled', 0.00, 0.00);

-- 2. Populate Users (10 rows)
INSERT INTO Users (Username, PasswordHash, Name, Role) VALUES 
('admin_junaid', 'hash123', 'Junaid Muhammad', 'admin'),
('att_ali', 'hash123', 'Ali Khan', 'attendant'), ('att_sara', 'hash123', 'Sara Ahmed', 'attendant'),
('att_zain', 'hash123', 'Zain Malik', 'attendant'), ('att_fatima', 'hash123', 'Fatima Noor', 'attendant'),
('att_bilal', 'hash123', 'Bilal Shah', 'attendant'), ('att_ayesha', 'hash123', 'Ayesha Tariq', 'attendant'),
('att_usman', 'hash123', 'Usman Ali', 'attendant'), ('att_hassan', 'hash123', 'Hassan Raza', 'attendant'),
('att_maryam', 'hash123', 'Maryam Bibi', 'attendant');

-- 3. Populate ParkingSlots (50 rows)
INSERT INTO ParkingSlots (SlotNumber, Type, Zone, Floor, Status) VALUES 
('A-01', 'standard', 'Zone A', 'G', 'available'), ('A-02', 'standard', 'Zone A', 'G', 'available'), ('A-03', 'standard', 'Zone A', 'G', 'occupied'), ('A-04', 'standard', 'Zone A', 'G', 'available'), ('A-05', 'VIP', 'Zone A', 'G', 'occupied'),
('A-06', 'VIP', 'Zone A', 'G', 'available'), ('A-07', 'reserved', 'Zone A', 'G', 'available'), ('A-08', 'reserved', 'Zone A', 'G', 'available'), ('A-09', 'disabled', 'Zone A', 'G', 'occupied'), ('A-10', 'disabled', 'Zone A', 'G', 'available'),
('B-01', 'standard', 'Zone B', '1', 'available'), ('B-02', 'standard', 'Zone B', '1', 'occupied'), ('B-03', 'standard', 'Zone B', '1', 'available'), ('B-04', 'standard', 'Zone B', '1', 'available'), ('B-05', 'VIP', 'Zone B', '1', 'available'),
('B-06', 'VIP', 'Zone B', '1', 'available'), ('B-07', 'reserved', 'Zone B', '1', 'occupied'), ('B-08', 'reserved', 'Zone B', '1', 'available'), ('B-09', 'disabled', 'Zone B', '1', 'available'), ('B-10', 'disabled', 'Zone B', '1', 'available'),
('C-01', 'standard', 'Zone C', '2', 'available'), ('C-02', 'standard', 'Zone C', '2', 'available'), ('C-03', 'standard', 'Zone C', '2', 'occupied'), ('C-04', 'standard', 'Zone C', '2', 'available'), ('C-05', 'VIP', 'Zone C', '2', 'available'),
('C-06', 'VIP', 'Zone C', '2', 'available'), ('C-07', 'reserved', 'Zone C', '2', 'available'), ('C-08', 'reserved', 'Zone C', '2', 'occupied'), ('C-09', 'disabled', 'Zone C', '2', 'available'), ('C-10', 'disabled', 'Zone C', '2', 'available'),
('D-01', 'standard', 'Zone D', 'Basement', 'available'), ('D-02', 'standard', 'Zone D', 'Basement', 'available'), ('D-03', 'standard', 'Zone D', 'Basement', 'available'), ('D-04', 'standard', 'Zone D', 'Basement', 'occupied'), ('D-05', 'VIP', 'Zone D', 'Basement', 'available'),
('D-06', 'VIP', 'Zone D', 'Basement', 'available'), ('D-07', 'reserved', 'Zone D', 'Basement', 'available'), ('D-08', 'reserved', 'Zone D', 'Basement', 'available'), ('D-09', 'disabled', 'Zone D', 'Basement', 'occupied'), ('D-10', 'disabled', 'Zone D', 'Basement', 'available'),
('E-01', 'standard', 'Zone A', 'G', 'available'), ('E-02', 'standard', 'Zone B', '1', 'available'), ('E-03', 'standard', 'Zone C', '2', 'available'), ('E-04', 'standard', 'Zone D', 'Basement', 'available'), ('E-05', 'VIP', 'Zone A', 'G', 'available'),
('E-06', 'VIP', 'Zone B', '1', 'available'), ('E-07', 'reserved', 'Zone C', '2', 'available'), ('E-08', 'reserved', 'Zone D', 'Basement', 'available'), ('E-09', 'disabled', 'Zone A', 'G', 'available'), ('E-10', 'disabled', 'Zone B', '1', 'available');

-- 4. Populate Vehicles (50 rows)
INSERT INTO Vehicles (LicensePlate, Type, OwnerName, Contact) VALUES 
('LEE-1011', 'car', 'Aamir Khan', '03001234567'), ('PSH-2022', 'bike', 'Saad Ali', '03111234567'), ('ISB-3033', 'van', 'Kashif Mehmood', '03221234567'), ('LHR-4044', 'car', 'Imran Nazir', '03331234567'), ('KHI-5055', 'truck', 'Tariq Jameel', '03441234567'),
('LEE-1012', 'car', 'Fahad Mustafa', '03001234568'), ('PSH-2023', 'bike', 'Noman Ijaz', '03111234568'), ('ISB-3034', 'van', 'Humayun Saeed', '03221234568'), ('LHR-4045', 'car', 'Faisal Qureshi', '03331234568'), ('KHI-5056', 'truck', 'Adnan Siddiqui', '03441234568'),
('LEE-1013', 'car', 'Sajal Aly', '03001234569'), ('PSH-2024', 'bike', 'Mahira Khan', '03111234569'), ('ISB-3035', 'van', 'Mehwish Hayat', '03221234569'), ('LHR-4046', 'car', 'Saba Qamar', '03331234569'), ('KHI-5057', 'truck', 'Hania Aamir', '03441234569'),
('LEE-1014', 'car', 'Atif Aslam', '03001234570'), ('PSH-2025', 'bike', 'Ali Zafar', '03111234570'), ('ISB-3036', 'van', 'Sahir Ali Bagga', '03221234570'), ('LHR-4047', 'car', 'Asim Azhar', '03331234570'), ('KHI-5058', 'truck', 'Rahat Fateh', '03441234570'),
('LEE-1015', 'car', 'Babar Azam', '03001234571'), ('PSH-2026', 'bike', 'Shaheen Afridi', '03111234571'), ('ISB-3037', 'van', 'Naseem Shah', '03221234571'), ('LHR-4048', 'car', 'Haris Rauf', '03331234571'), ('KHI-5059', 'truck', 'Shadab Khan', '03441234571'),
('LEE-1016', 'car', 'Rizwan Ahmed', '03001234572'), ('PSH-2027', 'bike', 'Fakhar Zaman', '03111234572'), ('ISB-3038', 'van', 'Imam Ul Haq', '03221234572'), ('LHR-4049', 'car', 'Hasan Ali', '03331234572'), ('KHI-5060', 'truck', 'Iftikhar Ahmed', '03441234572'),
('LEE-1017', 'car', 'Shoaib Malik', '03001234573'), ('PSH-2028', 'bike', 'Mohammad Amir', '03111234573'), ('ISB-3039', 'van', 'Wahab Riaz', '03221234573'), ('LHR-4050', 'car', 'Sarfaraz Ahmed', '03331234573'), ('KHI-5061', 'truck', 'Kamran Akmal', '03441234573'),
('LEE-1018', 'car', 'Umar Akmal', '03001234574'), ('PSH-2029', 'bike', 'Shahid Afridi', '03111234574'), ('ISB-3040', 'van', 'Misbah Ul Haq', '03221234574'), ('LHR-4051', 'car', 'Younis Khan', '03331234574'), ('KHI-5062', 'truck', 'Inzamam Ul Haq', '03441234574'),
('LEE-1019', 'car', 'Wasim Akram', '03001234575'), ('PSH-2030', 'bike', 'Waqar Younis', '03111234575'), ('ISB-3041', 'van', 'Shoaib Akhtar', '03221234575'), ('LHR-4052', 'car', 'Saeed Anwar', '03331234575'), ('KHI-5063', 'truck', 'Javed Miandad', '03441234575'),
('LEE-1020', 'car', 'Zaheer Abbas', '03001234576'), ('PSH-2031', 'bike', 'Majid Khan', '03111234576'), ('ISB-3042', 'van', 'Hanif Mohammad', '03221234576'), ('LHR-4053', 'car', 'Fazal Mahmood', '03331234576'), ('KHI-5064', 'truck', 'Abdul Qadir', '03441234576');

-- 5. Populate ParkingRecords (50 rows)
INSERT INTO ParkingRecords (VehicleID, SlotID, UserID, FeeID, EntryTime, ExitTime, Duration, Fee, PaymentStatus) VALUES
(1, 1, 2, 1, '2026-05-14 08:00:00', '2026-05-14 10:00:00', 2.00, 100.00, 'paid'), (2, 2, 3, 1, '2026-05-14 09:15:00', '2026-05-14 11:45:00', 2.50, 125.00, 'paid'),
(3, 3, 4, 1, '2026-05-15 07:30:00', NULL, NULL, NULL, 'unpaid'), (4, 4, 5, 1, '2026-05-14 10:00:00', '2026-05-14 11:00:00', 1.00, 50.00, 'paid'),
(5, 5, 6, 2, '2026-05-15 08:20:00', NULL, NULL, NULL, 'unpaid'), (6, 6, 7, 2, '2026-05-14 12:00:00', '2026-05-14 15:00:00', 3.00, 450.00, 'paid'),
(7, 7, 8, 3, '2026-05-14 13:30:00', '2026-05-14 14:30:00', 1.00, 100.00, 'paid'), (8, 8, 9, 3, '2026-05-14 14:00:00', '2026-05-14 18:00:00', 4.00, 400.00, 'paid'),
(9, 9, 10, 4, '2026-05-15 09:00:00', NULL, NULL, NULL, 'unpaid'), (10, 10, 2, 4, '2026-05-14 16:00:00', '2026-05-14 17:30:00', 1.50, 0.00, 'paid'),
(11, 11, 3, 1, '2026-05-14 08:45:00', '2026-05-14 12:45:00', 4.00, 200.00, 'paid'), (12, 12, 4, 1, '2026-05-15 10:15:00', NULL, NULL, NULL, 'unpaid'),
(13, 13, 5, 1, '2026-05-14 11:30:00', '2026-05-14 12:00:00', 0.50, 50.00, 'paid'), (14, 14, 6, 1, '2026-05-14 15:20:00', '2026-05-14 19:20:00', 4.00, 200.00, 'paid'),
(15, 15, 7, 2, '2026-05-14 09:00:00', '2026-05-14 10:30:00', 1.50, 225.00, 'paid'), (16, 16, 8, 2, '2026-05-14 17:00:00', '2026-05-14 18:00:00', 1.00, 150.00, 'paid'),
(17, 17, 9, 3, '2026-05-15 11:00:00', NULL, NULL, NULL, 'unpaid'), (18, 18, 10, 3, '2026-05-14 18:30:00', '2026-05-14 20:30:00', 2.00, 200.00, 'paid'),
(19, 19, 2, 4, '2026-05-14 10:45:00', '2026-05-14 14:45:00', 4.00, 0.00, 'paid'), (20, 20, 3, 4, '2026-05-14 12:15:00', '2026-05-14 13:15:00', 1.00, 0.00, 'paid'),
(21, 21, 4, 1, '2026-05-14 14:50:00', '2026-05-14 16:50:00', 2.00, 100.00, 'paid'), (22, 22, 5, 1, '2026-05-14 07:10:00', '2026-05-14 15:10:00', 8.00, 400.00, 'paid'),
(23, 23, 6, 1, '2026-05-15 08:30:00', NULL, NULL, NULL, 'unpaid'), (24, 24, 7, 1, '2026-05-14 16:40:00', '2026-05-14 17:40:00', 1.00, 50.00, 'paid'),
(25, 25, 8, 2, '2026-05-14 11:25:00', '2026-05-14 14:25:00', 3.00, 450.00, 'paid'), (26, 26, 9, 2, '2026-05-14 13:05:00', '2026-05-14 14:05:00', 1.00, 150.00, 'paid'),
(27, 27, 10, 3, '2026-05-14 15:55:00', '2026-05-14 18:55:00', 3.00, 300.00, 'paid'), (28, 28, 2, 3, '2026-05-15 12:00:00', NULL, NULL, NULL, 'unpaid'),
(29, 29, 3, 4, '2026-05-14 08:55:00', '2026-05-14 09:55:00', 1.00, 0.00, 'paid'), (30, 30, 4, 4, '2026-05-14 10:20:00', '2026-05-14 13:20:00', 3.00, 0.00, 'paid'),
(31, 31, 5, 1, '2026-05-14 12:40:00', '2026-05-14 14:40:00', 2.00, 100.00, 'paid'), (32, 32, 6, 1, '2026-05-14 17:15:00', '2026-05-14 19:15:00', 2.00, 100.00, 'paid'),
(33, 33, 7, 1, '2026-05-14 19:30:00', '2026-05-14 21:30:00', 2.00, 100.00, 'paid'), (34, 34, 8, 1, '2026-05-15 13:45:00', NULL, NULL, NULL, 'unpaid'),
(35, 35, 9, 2, '2026-05-14 08:15:00', '2026-05-14 09:15:00', 1.00, 150.00, 'paid'), (36, 36, 10, 2, '2026-05-14 14:10:00', '2026-05-14 16:10:00', 2.00, 300.00, 'paid'),
(37, 37, 2, 3, '2026-05-14 16:25:00', '2026-05-14 17:25:00', 1.00, 100.00, 'paid'), (38, 38, 3, 3, '2026-05-14 09:40:00', '2026-05-14 11:40:00', 2.00, 200.00, 'paid'),
(39, 39, 4, 4, '2026-05-15 14:30:00', NULL, NULL, NULL, 'unpaid'), (40, 40, 5, 4, '2026-05-14 11:15:00', '2026-05-14 12:15:00', 1.00, 0.00, 'paid'),
(41, 41, 6, 1, '2026-05-14 13:50:00', '2026-05-14 15:50:00', 2.00, 100.00, 'paid'), (42, 42, 7, 1, '2026-05-14 08:05:00', '2026-05-14 10:05:00', 2.00, 100.00, 'paid'),
(43, 43, 8, 1, '2026-05-14 10:35:00', '2026-05-14 12:35:00', 2.00, 100.00, 'paid'), (44, 44, 9, 1, '2026-05-14 15:45:00', '2026-05-14 18:45:00', 3.00, 150.00, 'paid'),
(45, 45, 10, 2, '2026-05-14 18:10:00', '2026-05-14 19:10:00', 1.00, 150.00, 'paid'), (46, 46, 2, 2, '2026-05-14 09:20:00', '2026-05-14 11:20:00', 2.00, 300.00, 'paid'),
(47, 47, 3, 3, '2026-05-14 12:55:00', '2026-05-14 14:55:00', 2.00, 200.00, 'paid'), (48, 48, 4, 3, '2026-05-14 14:40:00', '2026-05-14 15:40:00', 1.00, 100.00, 'paid'),
(49, 49, 5, 4, '2026-05-14 17:35:00', '2026-05-14 18:35:00', 1.00, 0.00, 'paid'), (50, 50, 6, 4, '2026-05-14 08:25:00', '2026-05-14 10:25:00', 2.00, 0.00, 'paid');