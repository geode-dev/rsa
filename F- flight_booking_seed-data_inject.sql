SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET XACT_ABORT ON;

BEGIN TRANSACTION;

INSERT INTO COUNTRY (CODE, NAME) VALUES
('IN', N'India'),
('AE', N'United Arab Emirates'),
('SG', N'Singapore');

SET IDENTITY_INSERT AIRPORT ON;
INSERT INTO AIRPORT (ID, IATACODE, NAME, CITY, COUNTRYCODE, TIMEZONEID, ISACTIVE) VALUES
(1, 'MAA', N'Chennai International Airport', N'Chennai', 'IN', 'Asia/Kolkata', 1),
(2, 'BLR', N'Kempegowda International Airport', N'Bengaluru', 'IN', 'Asia/Kolkata', 1),
(3, 'DEL', N'Indira Gandhi International Airport', N'Delhi', 'IN', 'Asia/Kolkata', 1),
(4, 'DXB', N'Dubai International Airport', N'Dubai', 'AE', 'Asia/Dubai', 1),
(5, 'BOM', N'Chhatrapati Shivaji Maharaj International Airport', N'Mumbai', 'IN', 'Asia/Kolkata', 1),
(6, 'HYD', N'Rajiv Gandhi International Airport', N'Hyderabad', 'IN', 'Asia/Kolkata', 1),
(7, 'SIN', N'Singapore Changi Airport', N'Singapore', 'SG', 'Asia/Singapore', 1);
SET IDENTITY_INSERT AIRPORT OFF;

SET IDENTITY_INSERT AIRCRAFTMODEL ON;
INSERT INTO AIRCRAFTMODEL (ID, MANUFACTURER, MODELNAME) VALUES
(1, N'Airbus', N'A320'),
(2, N'Boeing', N'737-800');
SET IDENTITY_INSERT AIRCRAFTMODEL OFF;

SET IDENTITY_INSERT AIRCRAFT ON;
INSERT INTO AIRCRAFT (ID, REGISTRATIONNO, AIRCRAFTMODELID, ISACTIVE) VALUES
(1, 'VT-ABC', 1, 1),
(2, 'VT-XYZ', 2, 1),
(3, 'VT-PQR', 1, 1);
SET IDENTITY_INSERT AIRCRAFT OFF;

SET IDENTITY_INSERT AIRCRAFTCABIN ON;
INSERT INTO AIRCRAFTCABIN (ID, AIRCRAFTID, CABINCLASSCODE, CABINSURCHARGE, FIRSTROW, LASTROW, LAYOUTPATTERN) VALUES
(1, 1, 'Business', 6000, 1, 2, '2-2'),
(2, 1, 'Economy', 0, 10, 13, '3-3'),
(3, 2, 'Business', 6000, 1, 2, '2-2'),
(4, 2, 'Economy', 0, 10, 13, '3-3'),
(5, 3, 'Business', 6000, 1, 2, '2-2'),
(6, 3, 'Economy', 0, 10, 13, '3-3');
SET IDENTITY_INSERT AIRCRAFTCABIN OFF;

SET IDENTITY_INSERT SEATCATEGORY ON;
INSERT INTO SEATCATEGORY (ID, CODE, NAME, DESCRIPTION, SEATCATEGORYSURCHARGE) VALUES
(1, 'STANDARD', N'Standard', N'Regular seat', 0),
(2, 'PREFERRED', N'Preferred', N'Seat near the front', 150),
(3, 'EXTRALEG', N'Extra legroom', N'More space for legs', 300),
(4, 'EXIT', N'Exit row', N'Adults only', 250);
SET IDENTITY_INSERT SEATCATEGORY OFF;

SET IDENTITY_INSERT AIRCRAFTSEAT ON;
INSERT INTO AIRCRAFTSEAT (ID, AIRCRAFTID, AIRCRAFTCABINID, ROWNO, COLUMNLETTER, SEATCATEGORYID, ISACTIVE) VALUES
(1, 1, 1, 1, 'A', 1, 1),
(2, 1, 1, 1, 'C', 1, 1),
(3, 1, 1, 1, 'D', 1, 1),
(4, 1, 1, 1, 'F', 1, 1),
(5, 1, 1, 2, 'A', 1, 1),
(6, 1, 1, 2, 'C', 1, 1),
(7, 1, 1, 2, 'D', 1, 1),
(8, 1, 1, 2, 'F', 1, 1),
(9, 1, 2, 10, 'A', 3, 1),
(10, 1, 2, 10, 'B', 3, 1),
(11, 1, 2, 10, 'C', 3, 1),
(12, 1, 2, 10, 'D', 3, 1),
(13, 1, 2, 10, 'E', 3, 1),
(14, 1, 2, 10, 'F', 3, 1),
(15, 1, 2, 11, 'A', 2, 1),
(16, 1, 2, 11, 'B', 2, 1),
(17, 1, 2, 11, 'C', 2, 1),
(18, 1, 2, 11, 'D', 2, 1),
(19, 1, 2, 11, 'E', 2, 1),
(20, 1, 2, 11, 'F', 2, 1),
(21, 1, 2, 12, 'A', 4, 1),
(22, 1, 2, 12, 'B', 4, 1),
(23, 1, 2, 12, 'C', 4, 1),
(24, 1, 2, 12, 'D', 4, 1),
(25, 1, 2, 12, 'E', 4, 1),
(26, 1, 2, 12, 'F', 4, 1),
(27, 1, 2, 13, 'A', 1, 1),
(28, 1, 2, 13, 'B', 1, 1),
(29, 1, 2, 13, 'C', 1, 1),
(30, 1, 2, 13, 'D', 1, 1),
(31, 1, 2, 13, 'E', 1, 1),
(32, 1, 2, 13, 'F', 1, 1),
(33, 2, 3, 1, 'A', 1, 1),
(34, 2, 3, 1, 'C', 1, 1),
(35, 2, 3, 1, 'D', 1, 1),
(36, 2, 3, 1, 'F', 1, 1),
(37, 2, 3, 2, 'A', 1, 1),
(38, 2, 3, 2, 'C', 1, 1),
(39, 2, 3, 2, 'D', 1, 1),
(40, 2, 3, 2, 'F', 1, 1),
(41, 2, 4, 10, 'A', 3, 1),
(42, 2, 4, 10, 'B', 3, 1),
(43, 2, 4, 10, 'C', 3, 1),
(44, 2, 4, 10, 'D', 3, 1),
(45, 2, 4, 10, 'E', 3, 1),
(46, 2, 4, 10, 'F', 3, 1),
(47, 2, 4, 11, 'A', 2, 1),
(48, 2, 4, 11, 'B', 2, 1),
(49, 2, 4, 11, 'C', 2, 1),
(50, 2, 4, 11, 'D', 2, 1),
(51, 2, 4, 11, 'E', 2, 1),
(52, 2, 4, 11, 'F', 2, 1),
(53, 2, 4, 12, 'A', 4, 1),
(54, 2, 4, 12, 'B', 4, 1),
(55, 2, 4, 12, 'C', 4, 1),
(56, 2, 4, 12, 'D', 4, 1),
(57, 2, 4, 12, 'E', 4, 1),
(58, 2, 4, 12, 'F', 4, 1),
(59, 2, 4, 13, 'A', 1, 1),
(60, 2, 4, 13, 'B', 1, 1),
(61, 2, 4, 13, 'C', 1, 1),
(62, 2, 4, 13, 'D', 1, 1),
(63, 2, 4, 13, 'E', 1, 1),
(64, 2, 4, 13, 'F', 1, 1),
(65, 3, 5, 1, 'A', 1, 1),
(66, 3, 5, 1, 'C', 1, 1),
(67, 3, 5, 1, 'D', 1, 1),
(68, 3, 5, 1, 'F', 1, 1),
(69, 3, 5, 2, 'A', 1, 1),
(70, 3, 5, 2, 'C', 1, 1),
(71, 3, 5, 2, 'D', 1, 1),
(72, 3, 5, 2, 'F', 1, 1),
(73, 3, 6, 10, 'A', 3, 1),
(74, 3, 6, 10, 'B', 3, 1),
(75, 3, 6, 10, 'C', 3, 1),
(76, 3, 6, 10, 'D', 3, 1),
(77, 3, 6, 10, 'E', 3, 1),
(78, 3, 6, 10, 'F', 3, 1),
(79, 3, 6, 11, 'A', 2, 1),
(80, 3, 6, 11, 'B', 2, 1),
(81, 3, 6, 11, 'C', 2, 1),
(82, 3, 6, 11, 'D', 2, 1),
(83, 3, 6, 11, 'E', 2, 1),
(84, 3, 6, 11, 'F', 2, 1),
(85, 3, 6, 12, 'A', 4, 1),
(86, 3, 6, 12, 'B', 4, 1),
(87, 3, 6, 12, 'C', 4, 1),
(88, 3, 6, 12, 'D', 4, 1),
(89, 3, 6, 12, 'E', 4, 1),
(90, 3, 6, 12, 'F', 4, 1),
(91, 3, 6, 13, 'A', 1, 1),
(92, 3, 6, 13, 'B', 1, 1),
(93, 3, 6, 13, 'C', 1, 1),
(94, 3, 6, 13, 'D', 1, 1),
(95, 3, 6, 13, 'E', 1, 1),
(96, 3, 6, 13, 'F', 1, 1);
SET IDENTITY_INSERT AIRCRAFTSEAT OFF;

SET IDENTITY_INSERT FLIGHT ON;
INSERT INTO FLIGHT (ID, FLIGHTNUMBER, AIRCRAFTID, ORIGINAIRPORTID, DESTINATIONAIRPORTID, DEPARTUREUTC, ARRIVALUTC, STATUS, BASEFARE) VALUES
(1, 'CD 220', 1, 1, 2, '2027-01-10T01:30:00', '2027-01-10T02:40:00', 'Scheduled', 3200),
(2, 'CD 340', 1, 2, 3, '2027-01-10T04:30:00', '2027-01-10T07:15:00', 'Scheduled', 5800),
(3, 'AB 101', 2, 1, 3, '2027-01-10T00:45:00', '2027-01-10T03:35:00', 'Scheduled', 9800),
(4, 'CD 341', 1, 3, 2, '2027-01-17T09:30:00', '2027-01-17T12:15:00', 'Scheduled', 5800),
(5, 'CD 221', 1, 2, 1, '2027-01-17T14:00:00', '2027-01-17T15:10:00', 'Scheduled', 3200),
(6, 'AB 102', 2, 3, 1, '2027-01-17T12:30:00', '2027-01-17T15:20:00', 'Scheduled', 9800),
(7, 'CD 450', 1, 3, 5, '2027-01-11T04:00:00', '2027-01-11T06:10:00', 'Scheduled', 5200),
(8, 'CD 451', 1, 5, 3, '2027-01-16T04:00:00', '2027-01-16T06:10:00', 'Scheduled', 5200),
(9, 'CD 610', 2, 3, 6, '2027-01-12T03:00:00', '2027-01-12T05:10:00', 'Scheduled', 5500),
(10, 'CD 611', 2, 6, 3, '2027-01-12T07:00:00', '2027-01-12T09:10:00', 'Scheduled', 5500),
(11, 'CD 710', 3, 1, 5, '2027-01-10T02:00:00', '2027-01-10T04:00:00', 'Scheduled', 4200),
(12, 'CD 712', 3, 5, 3, '2027-01-10T06:00:00', '2027-01-10T08:10:00', 'Scheduled', 5000),
(13, 'CD 713', 3, 3, 1, '2027-01-11T03:00:00', '2027-01-11T05:50:00', 'Scheduled', 9500),
(14, 'CD 810', 3, 1, 7, '2027-01-12T01:00:00', '2027-01-12T05:15:00', 'Scheduled', 8500),
(15, 'CD 811', 3, 7, 1, '2027-01-12T07:00:00', '2027-01-12T11:10:00', 'Scheduled', 8500),
(16, 'CD 910', 3, 1, 6, '2027-01-17T02:00:00', '2027-01-17T03:15:00', 'Scheduled', 3000),
(17, 'CD 911', 3, 6, 1, '2027-01-17T05:00:00', '2027-01-17T06:15:00', 'Scheduled', 3000);
SET IDENTITY_INSERT FLIGHT OFF;

INSERT INTO USERS (ID, EMAIL, PASSWORDHASH, FULLNAME, ROLE, ISACTIVE) VALUES
('aaaaaaaa-0000-0000-0000-000000000001', 'admin@example.com', 'SAMPLE_HASH_REPLACE', N'System Admin', 'Admin', 1),
('aaaaaaaa-0000-0000-0000-000000000002', 'a.kumar@example.com', 'SAMPLE_HASH_REPLACE', N'A. Kumar', 'Customer', 1),
('aaaaaaaa-0000-0000-0000-000000000003', 's.priya@example.com', 'SAMPLE_HASH_REPLACE', N'S. Priya', 'Customer', 1),
('aaaaaaaa-0000-0000-0000-000000000004', 'r.iyer@example.com', 'SAMPLE_HASH_REPLACE', N'R. Iyer', 'Customer', 1),
('aaaaaaaa-0000-0000-0000-000000000005', 'm.khan@example.com', 'SAMPLE_HASH_REPLACE', N'M. Khan', 'Customer', 1),
('aaaaaaaa-0000-0000-0000-000000000006', 'j.thomas@example.com', 'SAMPLE_HASH_REPLACE', N'J. Thomas', 'Customer', 1);

INSERT INTO BOOKING (ID, PNR, USERID, STATUS, TOTALAMOUNT, CREATEDATUTC) VALUES
('bbbbbbbb-0000-0000-0000-000000000001', 'K7X2QP', 'aaaaaaaa-0000-0000-0000-000000000002', 'Confirmed', 16350, '2026-12-23T06:00:00'),
('bbbbbbbb-0000-0000-0000-000000000002', 'M4T8RD', 'aaaaaaaa-0000-0000-0000-000000000003', 'Confirmed', 15800, '2026-12-23T06:10:00'),
('bbbbbbbb-0000-0000-0000-000000000003', 'H9C3LW', 'aaaaaaaa-0000-0000-0000-000000000004', 'Confirmed', 20150, '2026-12-23T06:15:00'),
('bbbbbbbb-0000-0000-0000-000000000004', 'P2N6VX', 'aaaaaaaa-0000-0000-0000-000000000005', 'Pending', 8650, '2026-12-23T06:20:00'),
('bbbbbbbb-0000-0000-0000-000000000005', 'T5B9KE', 'aaaaaaaa-0000-0000-0000-000000000006', 'Expired', 17300, '2026-12-23T06:25:00'),
('bbbbbbbb-0000-0000-0000-000000000006', 'W7F4JS', 'aaaaaaaa-0000-0000-0000-000000000004', 'Cancelled', 3000, '2026-12-23T06:30:00');

SET IDENTITY_INSERT PASSENGER ON;
INSERT INTO PASSENGER (ID, BOOKINGID, PASSENGERTYPE, FIRSTNAME, LASTNAME, TICKETNUMBER) VALUES
(1, 'bbbbbbbb-0000-0000-0000-000000000001', 'Adult', N'Arun', N'Kumar', '1760000000001'),
(2, 'bbbbbbbb-0000-0000-0000-000000000001', 'Child', N'Riya', N'Kumar', '1760000000002'),
(3, 'bbbbbbbb-0000-0000-0000-000000000002', 'Adult', N'Priya', N'Sundar', '1760000000003'),
(4, 'bbbbbbbb-0000-0000-0000-000000000003', 'Adult', N'Ravi', N'Iyer', '1760000000004'),
(5, 'bbbbbbbb-0000-0000-0000-000000000004', 'Adult', N'Imran', N'Khan', NULL),
(6, 'bbbbbbbb-0000-0000-0000-000000000005', 'Adult', N'Joseph', N'Thomas', NULL),
(7, 'bbbbbbbb-0000-0000-0000-000000000005', 'Child', N'Anna', N'Thomas', NULL),
(8, 'bbbbbbbb-0000-0000-0000-000000000006', 'Adult', N'Ravi', N'Iyer', NULL);
SET IDENTITY_INSERT PASSENGER OFF;

SET IDENTITY_INSERT SEATRESERVATION ON;
INSERT INTO SEATRESERVATION (ID, PASSENGERID, FLIGHTID, AIRCRAFTSEATID, DIRECTION, COUPONSEQUENCE, STATUS, PRICEPAID, CREATEDATUTC) VALUES
(1, 1, 1, 9, 'Outbound', 1, 'Confirmed', 3500, '2026-12-23T06:00:00'),
(2, 2, 1, 10, 'Outbound', 1, 'Confirmed', 2700, '2026-12-23T06:00:00'),
(3, 1, 2, 27, 'Outbound', 2, 'Confirmed', 5800, '2026-12-23T06:00:00'),
(4, 2, 2, 28, 'Outbound', 2, 'Confirmed', 4350, '2026-12-23T06:00:00'),
(5, 3, 3, 33, 'Outbound', 1, 'Confirmed', 15800, '2026-12-23T06:10:00'),
(6, 4, 3, 41, 'Outbound', 1, 'Confirmed', 10100, '2026-12-23T06:15:00'),
(7, 4, 6, 53, 'Return', 2, 'Confirmed', 10050, '2026-12-23T06:15:00'),
(8, 5, 14, 79, 'Outbound', 1, 'Held', 8650, '2026-12-23T06:20:00'),
(9, 6, 11, 75, 'Outbound', 1, 'Released', 4500, '2026-12-23T06:25:00'),
(10, 6, 12, 75, 'Outbound', 2, 'Released', 5300, '2026-12-23T06:25:00'),
(11, 7, 11, 76, 'Outbound', 1, 'Released', 3450, '2026-12-23T06:25:00'),
(12, 7, 12, 76, 'Outbound', 2, 'Released', 4050, '2026-12-23T06:25:00'),
(13, 8, 16, 92, 'Outbound', 1, 'Released', 3000, '2026-12-23T06:30:00');
SET IDENTITY_INSERT SEATRESERVATION OFF;

INSERT INTO PAYMENT (ID, BOOKINGID, AMOUNT, STATUS, CREATEDATUTC) VALUES
('cccccccc-0000-0000-0000-000000000001', 'bbbbbbbb-0000-0000-0000-000000000001', 16350, 'Succeeded', '2026-12-23T06:04:00'),
('cccccccc-0000-0000-0000-000000000002', 'bbbbbbbb-0000-0000-0000-000000000002', 15800, 'Succeeded', '2026-12-23T06:14:00'),
('cccccccc-0000-0000-0000-000000000003', 'bbbbbbbb-0000-0000-0000-000000000003', 20150, 'Succeeded', '2026-12-23T06:19:00'),
('cccccccc-0000-0000-0000-000000000006', 'bbbbbbbb-0000-0000-0000-000000000006', 3000, 'Failed', '2026-12-23T06:34:00');

COMMIT TRANSACTION;
