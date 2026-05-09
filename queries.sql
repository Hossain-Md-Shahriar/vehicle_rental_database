-- Table Creation

CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    role VARCHAR(10) NOT NULL DEFAULT 'Customer'
                        CHECK (role IN ('Admin', 'Customer'))
);

CREATE TABLE Vehicles (
    vehicle_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('car', 'bike', 'truck')),
    model VARCHAR(100) NOT NULL,
    registration_number VARCHAR(100) NOT NULL UNIQUE,
    rental_price NUMERIC(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'available'
                        CHECK (status IN ('available', 'rented', 'maintenance'))
);

CREATE TABLE Bookings (
    booking_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES Users(user_id),
    vehicle_id INT NOT NULL REFERENCES Vehicles(vehicle_id),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
                    CHECK (status IN ('pending', 'confirmed', 'completed', 'cancelled')),
    total_cost  NUMERIC(10, 2)  NOT NULL
);


-- Sample Data Insertion
-- Users
INSERT INTO Users (name, email, password, phone, role) VALUES
    ('Alice', 'alice@example.com', 'hashed_pw_1', '1234567890', 'Customer'),
    ('Bob', 'bob@example.com', 'hashed_pw_2', '0987654321', 'Admin'),
    ('Charlie', 'charlie@example.com', 'hashed_pw_3', '1122334455', 'Customer');

-- Vehicles
INSERT INTO Vehicles (name, type, model, registration_number, rental_price, status) VALUES
    ('Toyota Corolla', 'car', '2022', 'ABC-123', 50.00, 'available'),
    ('Honda Civic', 'car', '2021', 'DEF-456', 60.00, 'rented'),
    ('Yamaha R15', 'bike', '2023', 'GHI-789', 30.00, 'available'),
    ('Ford F-150', 'truck', '2020', 'JKL-012', 100.00, 'maintenance');

-- Bookings
INSERT INTO Bookings (user_id, vehicle_id, start_date, end_date, status, total_cost) VALUES
    (1, 2, '2023-10-01', '2023-10-05', 'completed', 240.00),
    (1, 2, '2023-11-01', '2023-11-03', 'completed', 120.00),
    (3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60.00),
    (1, 1, '2023-12-10', '2023-12-12', 'pending', 100.00);


-- SQL Queries
-- Query 1: JOIN
-- Retrieve booking information along with customer name and vehicle name.
SELECT
    b.booking_id,
    u.name AS customer_name,
    v.name AS vehicle_name,
    b.start_date,
    b.end_date,
    b.status
FROM Bookings b
INNER JOIN Users u ON b.user_id = u.user_id
INNER JOIN Vehicles v ON b.vehicle_id = v.vehicle_id;


-- Query 2: EXISTS
-- Find all vehicles that have never been booked.
SELECT *
FROM Vehicles v
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings b
    WHERE b.vehicle_id = v.vehicle_id
)
ORDER BY v.vehicle_id;


-- Query 3: WHERE
-- Retrieve all available vehicles of a specific type (cars).
SELECT *
FROM Vehicles
WHERE status = 'available'
  AND type = 'car';


-- Query 4: GROUP BY and HAVING
-- Find total bookings per vehicle and show only those with more than 2 bookings.
SELECT
    v.name AS vehicle_name,
    COUNT(b.booking_id) AS total_bookings
FROM Bookings b
INNER JOIN Vehicles v ON b.vehicle_id = v.vehicle_id
GROUP BY v.name
HAVING COUNT(b.booking_id) > 2;