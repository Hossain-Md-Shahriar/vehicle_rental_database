# Vehicle Rental System

This project demonstrates SQL queries for a **Vehicle Rental System** database and shows how to retrieve and analyze booking and vehicle data using **JOIN, WHERE, NOT EXISTS, GROUP BY, and HAVING**.

---

## Query 1: Booking Info with Customer & Vehicle Names (JOIN)

**Purpose:** Display booking details along with the **customer name** and **vehicle name**.

**How it works:**
- `INNER JOIN users` links each booking to the customer who made it.
- `INNER JOIN vehicles` links each booking to the vehicle that was booked.
- `SELECT` fetches `booking_id`, `customer_name`, `vehicle_name`, `start_date`, `end_date`, and `status`.

**SQL Query:**
```sql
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
```
---

## Query 2: Vehicles Never Booked (NOT EXISTS)

**Purpose:** Find all vehicles that have **no bookings at all**.

**How it works:**
- For each vehicle in the `vehicles` table, a subquery checks the `bookings` table for a matching `vehicle_id`.
- `NOT EXISTS` returns only those vehicles for which **no matching booking is found**.

**SQL Query:**
```sql
SELECT *
FROM Vehicles v
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings b
    WHERE b.vehicle_id = v.vehicle_id
)
ORDER BY v.vehicle_id;
```
---

## Query 3: Available Vehicles of a Specific Type (WHERE)

**Purpose:** Filter vehicles by **type** (e.g., cars) that are currently **available to rent**.

**How it works:**
- `WHERE type = 'car'` narrows results to cars only.
- `AND status = 'available'` ensures only vehicles ready for rental are returned.

**SQL Query:**
```sql
SELECT *
FROM Vehicles
WHERE status = 'available'
  AND type = 'car';
```
---

## Query 4: Vehicles with More Than 2 Bookings (GROUP BY + HAVING)

**Purpose:** Count the total bookings per vehicle and return only those **booked more than twice**.

**How it works:**
- `JOIN bookings` links each vehicle to its booking records.
- `GROUP BY v.name` groups all rows by vehicle so bookings can be counted per vehicle.
- `COUNT(b.booking_id)` tallies the number of bookings for each group.
- `HAVING COUNT(...) > 2` filters out any vehicle with 2 or fewer bookings.

**SQL Query:**
```sql
SELECT
    v.name AS vehicle_name,
    COUNT(b.booking_id) AS total_bookings
FROM Bookings b
INNER JOIN Vehicles v ON b.vehicle_id = v.vehicle_id
GROUP BY v.name
HAVING COUNT(b.booking_id) > 2;
```