-- SQLite companion for the 13-table reporting workbook. Load in an empty database.
-- Passenger and crew identities and payment references are fictional.
PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE Airport (
    airport_id INTEGER PRIMARY KEY,
    iata_code TEXT,
    airport_name TEXT,
    city TEXT,
    country TEXT,
    timezone TEXT
);

CREATE TABLE Airline (
    airline_id INTEGER PRIMARY KEY,
    iata_code TEXT,
    airline_name TEXT,
    country TEXT,
    hub_airport_id INTEGER REFERENCES Airport(airport_id)
);

CREATE TABLE Aircraft (
    aircraft_id INTEGER PRIMARY KEY,
    registration_no TEXT,
    model TEXT,
    total_seats INTEGER,
    economy_seats INTEGER,
    business_seats INTEGER,
    first_seats INTEGER,
    airline_id INTEGER REFERENCES Airline(airline_id)
);

CREATE TABLE Flight (
    flight_id INTEGER PRIMARY KEY,
    flight_number TEXT,
    airline_id INTEGER REFERENCES Airline(airline_id),
    aircraft_id INTEGER REFERENCES Aircraft(aircraft_id),
    origin_id INTEGER REFERENCES Airport(airport_id),
    dest_id INTEGER REFERENCES Airport(airport_id),
    scheduled_dep TEXT,
    scheduled_arr TEXT,
    status TEXT,
    delay_minutes INTEGER,
    delay_reason TEXT,
    economy_fare NUMERIC,
    business_fare NUMERIC,
    first_fare NUMERIC
);

CREATE TABLE Passenger (
    passenger_id INTEGER PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    email TEXT,
    phone TEXT,
    passport_no TEXT,
    nationality TEXT,
    date_of_birth TEXT,
    loyalty_miles INTEGER,
    loyalty_tier TEXT,
    registered_on TEXT
);

CREATE TABLE Booking (
    booking_id INTEGER PRIMARY KEY,
    pnr TEXT UNIQUE,
    passenger_id INTEGER REFERENCES Passenger(passenger_id),
    flight_id INTEGER REFERENCES Flight(flight_id),
    cabin_class TEXT,
    seat_number TEXT,
    booking_status TEXT,
    check_in_status TEXT,
    base_fare NUMERIC,
    taxes NUMERIC,
    ancillary_fees NUMERIC,
    total_amount NUMERIC,
    booked_on TEXT
);

CREATE TABLE Payment (
    payment_id INTEGER PRIMARY KEY,
    booking_id INTEGER REFERENCES Booking(booking_id),
    payment_type TEXT,
    amount NUMERIC,
    method TEXT,
    status TEXT,
    transaction_ref TEXT,
    paid_on TEXT
);

CREATE TABLE Baggage (
    baggage_id INTEGER PRIMARY KEY,
    booking_id INTEGER REFERENCES Booking(booking_id),
    bag_type TEXT,
    weight_kg NUMERIC,
    allowance_kg NUMERIC,
    excess_fee NUMERIC
);

CREATE TABLE Crew (
    crew_id INTEGER PRIMARY KEY,
    employee_id TEXT,
    first_name TEXT,
    last_name TEXT,
    role TEXT,
    airline_id INTEGER REFERENCES Airline(airline_id),
    seniority_years INTEGER,
    is_active INTEGER
);

CREATE TABLE FlightCrew (
    assignment_id INTEGER PRIMARY KEY,
    flight_id INTEGER REFERENCES Flight(flight_id),
    crew_id INTEGER REFERENCES Crew(crew_id),
    duty_minutes INTEGER
);

CREATE TABLE Waitlist (
    waitlist_id INTEGER PRIMARY KEY,
    flight_id INTEGER REFERENCES Flight(flight_id),
    passenger_id INTEGER REFERENCES Passenger(passenger_id),
    cabin_class TEXT,
    waitlist_status TEXT,
    queued_on TEXT
);

CREATE TABLE CodeshareAgreement (
    agreement_id INTEGER PRIMARY KEY,
    airline_id_1 INTEGER REFERENCES Airline(airline_id),
    airline_id_2 INTEGER REFERENCES Airline(airline_id),
    valid_from TEXT,
    valid_to TEXT
);

CREATE TABLE LoyaltyTransaction (
    txn_id INTEGER PRIMARY KEY,
    passenger_id INTEGER REFERENCES Passenger(passenger_id),
    booking_id INTEGER REFERENCES Booking(booking_id),
    miles_earned INTEGER,
    miles_redeemed INTEGER,
    txn_date TEXT,
    description TEXT
);

INSERT INTO Airport (
    airport_id, iata_code, airport_name, city, country, timezone
)
VALUES
    (1, 'DEL', 'Indira Gandhi International Airport', 'New Delhi', 'India', 'Asia/Kolkata'),
    (2, 'BOM', 'Chhatrapati Shivaji Maharaj International', 'Mumbai', 'India', 'Asia/Kolkata'),
    (3, 'BLR', 'Kempegowda International Airport', 'Bengaluru', 'India', 'Asia/Kolkata'),
    (4, 'HYD', 'Rajiv Gandhi International Airport', 'Hyderabad', 'India', 'Asia/Kolkata'),
    (5, 'MAA', 'Chennai International Airport', 'Chennai', 'India', 'Asia/Kolkata'),
    (6, 'CCU', 'Netaji Subhash Chandra Bose International', 'Kolkata', 'India', 'Asia/Kolkata'),
    (7, 'DXB', 'Dubai International Airport', 'Dubai', 'UAE', 'Asia/Dubai'),
    (8, 'LHR', 'London Heathrow Airport', 'London', 'UK', 'Europe/London'),
    (9, 'JFK', 'John F. Kennedy International Airport', 'New York', 'USA', 'America/New_York'),
    (10, 'SIN', 'Singapore Changi Airport', 'Singapore', 'Singapore', 'Asia/Singapore');

INSERT INTO Airline (
    airline_id, iata_code, airline_name, country, hub_airport_id
)
VALUES
    (1, 'AI', 'Air India', 'India', 1),
    (2, '6E', 'IndiGo', 'India', 2),
    (3, 'SG', 'SpiceJet', 'India', 1),
    (4, 'EK', 'Emirates', 'UAE', 7),
    (5, 'BA', 'British Airways', 'UK', 8);

INSERT INTO Aircraft (
    aircraft_id, registration_no, model, total_seats, economy_seats, business_seats,
    first_seats, airline_id
)
VALUES
    (1, 'VT-ANB', 'Boeing 787-8', 256, 210, 42, 4, 1),
    (2, 'VT-INA', 'Airbus A320neo', 180, 162, 18, 0, 2),
    (3, 'VT-SGH', 'Boeing 737-800', 162, 150, 12, 0, 3),
    (4, 'A6-EKA', 'Airbus A380-800', 517, 399, 76, 14, 4),
    (5, 'G-XWBA', 'Airbus A350-1000', 369, 256, 56, 0, 5),
    (6, 'VT-INB', 'Airbus A320neo', 180, 162, 18, 0, 2),
    (7, 'VT-ANC', 'Boeing 777-300ER', 342, 238, 70, 34, 1);

INSERT INTO Flight (
    flight_id, flight_number, airline_id, aircraft_id, origin_id, dest_id,
    scheduled_dep, scheduled_arr, status, delay_minutes, delay_reason, economy_fare,
    business_fare, first_fare
)
VALUES
    (1, 'AI101', 1, 1, 1, 2, '2026-04-10 06:00:00', '2026-04-10 08:05:00', 'On-Time', 0, NULL, 4500, 12000, 25000),
    (2, '6E201', 2, 2, 2, 3, '2026-04-10 07:30:00', '2026-04-10 09:15:00', 'Delayed', 45, 'ATC Hold', 3200, NULL, NULL),
    (3, 'AI202', 1, 7, 1, 7, '2026-04-10 10:00:00', '2026-04-10 12:30:00', 'On-Time', 0, NULL, 18000, 45000, 95000),
    (4, 'EK501', 4, 4, 7, 9, '2026-04-10 02:00:00', '2026-04-10 12:30:00', 'Boarding', 0, NULL, 55000, 140000, 290000),
    (5, '6E305', 2, 6, 3, 4, '2026-04-10 14:00:00', '2026-04-10 15:10:00', 'Scheduled', 0, NULL, 2100, NULL, NULL),
    (6, 'SG101', 3, 3, 1, 6, '2026-04-10 16:30:00', '2026-04-10 19:45:00', 'Delayed', 80, 'Weather', 3800, NULL, NULL),
    (7, 'AI303', 1, 7, 2, 8, '2026-04-11 22:45:00', '2026-04-12 04:30:00', 'Scheduled', 0, NULL, 32000, 85000, 160000),
    (8, 'BA201', 5, 5, 8, 9, '2026-04-12 10:15:00', '2026-04-12 13:00:00', 'Scheduled', 0, NULL, 48000, 120000, NULL),
    (9, '6E410', 2, 2, 4, 5, '2026-04-11 08:00:00', '2026-04-11 09:30:00', 'Scheduled', 0, NULL, 1900, NULL, NULL),
    (10, 'AI505', 1, 1, 5, 1, '2026-04-11 11:00:00', '2026-04-11 13:20:00', 'Scheduled', 0, NULL, 4800, 13000, NULL),
    (11, '6E211', 2, 2, 2, 3, '2026-04-13 07:30:00', '2026-04-13 09:15:00', 'Scheduled', 0, NULL, 3100, NULL, NULL),
    (12, 'AI111', 1, 7, 1, 10, '2026-04-10 23:00:00', '2026-04-11 06:30:00', 'Scheduled', 0, NULL, 22000, 58000, 110000),
    (13, 'SG202', 3, 3, 6, 2, '2026-04-10 09:00:00', '2026-04-10 11:30:00', 'Cancelled', 0, 'Operational', 3500, NULL, NULL),
    (14, 'EK601', 4, 4, 9, 7, '2026-04-13 14:00:00', '2026-04-14 11:30:00', 'Scheduled', 0, NULL, 52000, 135000, 280000),
    (15, 'AI606', 1, 1, 1, 3, '2026-04-12 06:30:00', '2026-04-12 08:45:00', 'Scheduled', 0, NULL, 4200, 11500, NULL);

INSERT INTO Passenger (
    passenger_id, first_name, last_name, email, phone, passport_no, nationality,
    date_of_birth, loyalty_miles, loyalty_tier, registered_on
)
VALUES
    (1, 'Passenger', 'Demo01', 'p01@example.org', '+1-202-555-0101', 'DEMO0001', 'Indian', '1990-01-01', 2400, 'Silver', '2024-01-01 10:00:00'),
    (2, 'Passenger', 'Demo02', 'p02@example.org', '+1-202-555-0102', 'DEMO0002', 'Indian', '1990-01-02', 800, 'Bronze', '2024-02-15 09:00:00'),
    (3, 'Passenger', 'Demo03', 'p03@example.org', '+1-202-555-0103', 'DEMO0003', 'Indian', '1990-01-03', 5100, 'Gold', '2023-06-10 14:00:00'),
    (4, 'Passenger', 'Demo04', 'p04@example.org', '+1-202-555-0104', 'DEMO0004', 'Indian', '1990-01-04', 12000, 'Platinum', '2022-03-20 11:00:00'),
    (5, 'Passenger', 'Demo05', 'p05@example.org', '+1-202-555-0105', 'DEMO0005', 'Indian', '1990-01-05', 450, 'Bronze', '2025-01-10 08:00:00'),
    (6, 'Passenger', 'Demo06', 'p06@example.org', '+1-202-555-0106', 'DEMO0006', 'Indian', '1990-01-06', 7800, 'Gold', '2021-11-05 15:00:00'),
    (7, 'Passenger', 'Demo07', 'p07@example.org', '+1-202-555-0107', 'DEMO0007', 'Indian', '1990-01-07', 300, 'Bronze', '2025-03-01 10:00:00'),
    (8, 'Passenger', 'Demo08', 'p08@example.org', '+1-202-555-0108', 'DEMO0008', 'Indian', '1990-01-08', 15500, 'Platinum', '2020-08-14 09:00:00'),
    (9, 'Passenger', 'Demo09', 'p09@example.org', '+1-202-555-0109', 'DEMO0009', 'Indian', '1990-01-09', 9200, 'Gold', '2019-05-20 16:00:00'),
    (10, 'Passenger', 'Demo10', 'p10@example.org', '+1-202-555-0110', 'DEMO0010', 'Indian', '1990-01-10', 600, 'Bronze', '2024-12-01 11:00:00'),
    (11, 'Passenger', 'Demo11', 'p11@example.org', '+1-202-555-0111', 'DEMO0011', 'Indian', '1990-01-11', 22000, 'Platinum', '2018-01-15 08:00:00'),
    (12, 'Passenger', 'Demo12', 'p12@example.org', '+1-202-555-0112', 'DEMO0012', 'Indian', '1990-01-12', 4300, 'Silver', '2022-09-10 13:00:00');

INSERT INTO Booking (
    booking_id, pnr, passenger_id, flight_id, cabin_class, seat_number,
    booking_status, check_in_status, base_fare, taxes, ancillary_fees, total_amount,
    booked_on
)
VALUES
    (1, 'ABC123', 1, 1, 'Economy', '14C', 'Confirmed', 'Checked In', 4500, 810, 0, 5310, '2026-03-01 10:00:00'),
    (2, 'DEF456', 2, 1, 'Business', '3A', 'Confirmed', 'Not Checked In', 12000, 2160, 500, 14660, '2026-03-05 11:00:00'),
    (3, 'GHI789', 3, 2, 'Economy', '22F', 'Confirmed', 'Checked In', 3200, 576, 200, 3976, '2026-03-10 09:00:00'),
    (4, 'JKL012', 4, 3, 'Business', '2B', 'Confirmed', 'Not Checked In', 45000, 8100, 0, 53100, '2026-02-20 14:00:00'),
    (5, 'MNO345', 5, 5, 'Economy', '18A', 'Confirmed', 'Not Checked In', 2100, 378, 0, 2478, '2026-03-25 16:00:00'),
    (6, 'PQR678', 6, 6, 'Economy', '9D', 'Confirmed', 'Not Checked In', 3800, 684, 0, 4484, '2026-03-15 12:00:00'),
    (7, 'STU901', 7, 7, 'Economy', '31B', 'Confirmed', 'Not Checked In', 32000, 5760, 0, 37760, '2026-03-28 10:00:00'),
    (8, 'VWX234', 8, 4, 'First', '1A', 'Confirmed', 'Boarded', 290000, 52200, 1500, 343700, '2026-01-15 08:00:00'),
    (9, 'YZA567', 9, 9, 'Economy', '5C', 'Confirmed', 'Not Checked In', 1900, 342, 0, 2242, '2026-04-01 09:00:00'),
    (10, 'BCD890', 10, 10, 'Economy', '12E', 'Cancelled', 'Not Checked In', 4800, 864, 0, 5664, '2026-02-10 11:00:00'),
    (11, 'EFG123', 1, 12, 'Business', '4A', 'Confirmed', 'Not Checked In', 58000, 10440, 0, 68440, '2026-03-30 08:00:00'),
    (12, 'HIJ456', 3, 15, 'Economy', '8B', 'Confirmed', 'Not Checked In', 4200, 756, 0, 4956, '2026-04-05 10:00:00'),
    (13, 'KLM789', 4, 7, 'First', '1B', 'Confirmed', 'Not Checked In', 160000, 28800, 2000, 190800, '2026-03-22 15:00:00'),
    (14, 'NOP012', 6, 6, 'Economy', '10E', 'Cancelled', 'Not Checked In', 3800, 684, 0, 4484, '2026-03-14 09:00:00'),
    (15, 'QRS345', 11, 4, 'Business', '5C', 'Confirmed', 'Boarded', 140000, 25200, 0, 165200, '2026-01-12 07:00:00'),
    (16, 'TUV678', 12, 2, 'Economy', '25A', 'Confirmed', 'Checked In', 3200, 576, 300, 4076, '2026-03-08 14:00:00'),
    (17, 'WXY901', 8, 3, 'Economy', '6F', 'Confirmed', 'Not Checked In', 18000, 3240, 0, 21240, '2026-02-18 13:00:00'),
    (18, 'ZAB234', 2, 11, 'Economy', '19C', 'Confirmed', 'Not Checked In', 3100, 558, 0, 3658, '2026-04-02 11:00:00'),
    (19, 'CDE567', 5, 1, 'Economy', '27D', 'Waitlisted', 'Not Checked In', 4500, 810, 0, 5310, '2026-04-08 10:00:00'),
    (20, 'FGH890', 9, 10, 'Economy', '14A', 'Cancelled', 'Not Checked In', 4800, 864, 0, 5664, '2026-03-01 12:00:00');

INSERT INTO Payment (
    payment_id, booking_id, payment_type, amount, method, status, transaction_ref,
    paid_on
)
VALUES
    (1, 1, 'Payment', 5310, 'UPI', 'Success', 'DEMO-TXN-001', '2026-03-01 10:05:00'),
    (2, 2, 'Payment', 14660, 'Credit Card', 'Success', 'DEMO-TXN-002', '2026-03-05 11:10:00'),
    (3, 3, 'Payment', 3976, 'Debit Card', 'Success', 'DEMO-TXN-003', '2026-03-10 09:05:00'),
    (4, 4, 'Payment', 53100, 'Credit Card', 'Success', 'DEMO-TXN-004', '2026-02-20 14:10:00'),
    (5, 5, 'Payment', 2478, 'UPI', 'Success', 'DEMO-TXN-005', '2026-03-25 16:05:00'),
    (6, 6, 'Payment', 4484, 'Net Banking', 'Success', 'DEMO-TXN-006', '2026-03-15 12:10:00'),
    (7, 7, 'Payment', 37760, 'Credit Card', 'Success', 'DEMO-TXN-007', '2026-03-28 10:05:00'),
    (8, 8, 'Payment', 343700, 'Credit Card', 'Success', 'DEMO-TXN-008', '2026-01-15 08:10:00'),
    (9, 9, 'Payment', 2242, 'Wallet', 'Success', 'DEMO-TXN-009', '2026-04-01 09:05:00'),
    (10, 10, 'Payment', 5664, 'UPI', 'Success', 'DEMO-TXN-010', '2026-02-10 11:05:00'),
    (11, 10, 'Refund', 4530, 'UPI', 'Pending', 'DEMO-TXN-011', '2026-02-12 10:00:00'),
    (12, 11, 'Payment', 68440, 'Credit Card', 'Success', 'DEMO-TXN-012', '2026-03-30 08:10:00'),
    (13, 12, 'Payment', 4956, 'Debit Card', 'Success', 'DEMO-TXN-013', '2026-04-05 10:05:00'),
    (14, 13, 'Payment', 190800, 'Credit Card', 'Success', 'DEMO-TXN-014', '2026-03-22 15:10:00'),
    (15, 14, 'Payment', 4484, 'UPI', 'Success', 'DEMO-TXN-015', '2026-03-14 09:05:00'),
    (16, 14, 'Refund', 3584, 'UPI', 'Processed', 'DEMO-TXN-016', '2026-03-16 08:00:00'),
    (17, 15, 'Payment', 165200, 'Credit Card', 'Success', 'DEMO-TXN-017', '2026-01-12 07:10:00'),
    (18, 16, 'Payment', 4076, 'Net Banking', 'Success', 'DEMO-TXN-018', '2026-03-08 14:10:00'),
    (19, 17, 'Payment', 21240, 'Credit Card', 'Success', 'DEMO-TXN-019', '2026-02-18 13:10:00'),
    (20, 18, 'Payment', 3658, 'UPI', 'Success', 'DEMO-TXN-020', '2026-04-02 11:05:00'),
    (21, 20, 'Payment', 5664, 'Debit Card', 'Success', 'DEMO-TXN-021', '2026-03-01 12:05:00'),
    (22, 20, 'Refund', 4530, 'Debit Card', 'Pending', 'DEMO-TXN-022', '2026-03-03 10:00:00');

INSERT INTO Baggage (
    baggage_id, booking_id, bag_type, weight_kg, allowance_kg, excess_fee
)
VALUES
    (1, 1, 'Checked', 22.5, 23, 0),
    (2, 1, 'Cabin', 7, 7, 0),
    (3, 3, 'Checked', 28, 23, 750),
    (4, 3, 'Cabin', 6.5, 7, 0),
    (5, 4, 'Checked', 35, 32, 900),
    (6, 8, 'Checked', 25, 32, 0),
    (7, 8, 'Checked', 30, 32, 0),
    (8, 15, 'Checked', 40, 32, 1200),
    (9, 16, 'Checked', 26, 23, 450),
    (10, 17, 'Checked', 22, 23, 0),
    (11, 2, 'Checked', 18, 32, 0),
    (12, 7, 'Checked', 24, 23, 0);

INSERT INTO Crew (
    crew_id, employee_id, first_name, last_name, role, airline_id, seniority_years,
    is_active
)
VALUES
    (1, 'EMP001', 'Crew', 'Demo01', 'Captain', 1, 18, 1),
    (2, 'EMP002', 'Crew', 'Demo02', 'Co-Pilot', 1, 10, 1),
    (3, 'EMP003', 'Crew', 'Demo03', 'Purser', 1, 12, 1),
    (4, 'EMP004', 'Crew', 'Demo04', 'Flight Attendant', 1, 6, 1),
    (5, 'EMP005', 'Crew', 'Demo05', 'Captain', 2, 15, 1),
    (6, 'EMP006', 'Crew', 'Demo06', 'Co-Pilot', 2, 8, 1),
    (7, 'EMP007', 'Crew', 'Demo07', 'Flight Attendant', 2, 4, 1),
    (8, 'EMP008', 'Crew', 'Demo08', 'Purser', 2, 9, 1),
    (9, 'EMP009', 'Crew', 'Demo09', 'Captain', 3, 20, 1),
    (10, 'EMP010', 'Crew', 'Demo10', 'Co-Pilot', 3, 11, 1),
    (11, 'EMP011', 'Crew', 'Demo11', 'Flight Attendant', 4, 7, 1),
    (12, 'EMP012', 'Crew', 'Demo12', 'Purser', 4, 14, 1),
    (13, 'EMP013', 'Crew', 'Demo13', 'Captain', 1, 22, 1),
    (14, 'EMP014', 'Crew', 'Demo14', 'Co-Pilot', 1, 9, 1);

INSERT INTO FlightCrew (
    assignment_id, flight_id, crew_id, duty_minutes
)
VALUES
    (1, 1, 1, 125),
    (2, 1, 2, 125),
    (3, 1, 3, 125),
    (4, 1, 4, 125),
    (5, 2, 5, 105),
    (6, 2, 6, 105),
    (7, 2, 7, 105),
    (8, 2, 8, 105),
    (9, 3, 1, 150),
    (10, 3, 2, 150),
    (11, 3, 3, 150),
    (12, 3, 4, 150),
    (13, 4, 11, 590),
    (14, 4, 12, 590),
    (15, 6, 9, 195),
    (16, 6, 10, 195),
    (17, 7, 13, 225),
    (18, 7, 14, 225),
    (19, 7, 3, 225),
    (20, 7, 4, 225),
    (21, 9, 5, 90),
    (22, 9, 6, 90),
    (23, 10, 1, 140),
    (24, 10, 2, 140),
    (25, 12, 13, 335),
    (26, 12, 14, 335),
    (27, 12, 3, 335),
    (28, 12, 4, 335);

INSERT INTO Waitlist (
    waitlist_id, flight_id, passenger_id, cabin_class, waitlist_status, queued_on
)
VALUES
    (1, 1, 5, 'Economy', 'Waiting', '2026-04-08 10:00:00'),
    (2, 1, 10, 'Economy', 'Waiting', '2026-04-08 11:00:00'),
    (3, 2, 7, 'Economy', 'Waiting', '2026-04-09 09:00:00'),
    (4, 6, 12, 'Economy', 'Promoted', '2026-03-13 10:00:00');

INSERT INTO CodeshareAgreement (
    agreement_id, airline_id_1, airline_id_2, valid_from, valid_to
)
VALUES
    (1, 1, 4, '2024-01-01', '2026-12-31'),
    (2, 1, 5, '2023-06-01', '2026-12-31'),
    (3, 2, 4, '2024-03-01', '2027-03-01');

INSERT INTO LoyaltyTransaction (
    txn_id, passenger_id, booking_id, miles_earned, miles_redeemed, txn_date,
    description
)
VALUES
    (1, 1, 1, 240, 0, '2026-03-01 10:10:00', 'Miles earned — AI101 DEL-BOM Economy'),
    (2, 2, 3, 160, 0, '2026-03-10 09:10:00', 'Miles earned — 6E201 BOM-BLR Economy'),
    (3, 3, 4, 2250, 0, '2026-02-20 14:15:00', 'Miles earned — AI202 DEL-DXB Business'),
    (4, 4, 8, 14500, 0, '2026-01-15 08:15:00', 'Miles earned — EK501 DXB-JFK First'),
    (5, 1, 11, 2900, 0, '2026-03-30 08:15:00', 'Miles earned — AI111 DEL-SIN Business'),
    (6, 10, NULL, 0, 500, '2026-03-20 10:00:00', 'Miles redeemed for seat upgrade'),
    (7, 6, 6, 190, 0, '2026-03-15 12:15:00', 'Miles earned — SG101 DEL-CCU Economy'),
    (8, 8, 17, 900, 0, '2026-02-18 13:15:00', 'Miles earned — AI202 BOM-DXB Business');

COMMIT;
