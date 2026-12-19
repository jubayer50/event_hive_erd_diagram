-- project eventHive
-- Database: PostgreSQL
-- Tables names: users, events, bookings

-- Query 1: Retrieve complete booking history with attendee and event details,
-- including cancelled bookings, ordered by booking ID in ascending order.
SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked AS tickets_booked,
    b.total_price AS total_price,
    b.status AS status
FROM bookings AS b
INNER JOIN events AS e ON b.event_id = e.id
INNER JOIN users AS u ON b.attendee_id = u.id
ORDER BY b.id ASC;


-- Query 2: Find events that have never received any booking.
-- NOT EXISTS checks whether an event has no matching record in the bookings table.
-- Events with cancelled bookings are also excluded because they have booking history.
SELECT
    e.id AS event_id,
    e.title,
    e.category
FROM events AS e
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings AS b
    WHERE b.event_id = e.id
)
ORDER BY e.id ASC;


-- Query 3: Find available tech events starting on or after
-- 1 February 2027 at 09:00 AM (Dhaka time, UTC+06:00).
-- Only events with at least one available seat are included.
SELECT
    id AS event_id,
    title,
    available_seats,
    price
FROM events
WHERE category = 'tech'
    AND available_seats >= 1
    AND date >= '2027-02-01 09:00:00+06'
ORDER BY date ASC, id ASC;


-- Query 4: Calculate confirmed bookings, total tickets sold,
-- and total revenue for each event.
-- Show only events with more than two confirmed bookings.
-- Keep events with the same title separate using event ID.
SELECT
    e.id AS event_id,
    e.title,
    COUNT(b.id) AS confirmed_bookings,
    SUM(b.tickets_booked) AS tickets_sold,
    SUM(b.total_price) AS revenue
FROM events AS e
INNER JOIN bookings AS b ON e.id = b.event_id
WHERE b.status = 'confirmed'
GROUP BY e.id, e.title
HAVING COUNT(b.id) > 2
ORDER BY revenue DESC, event_id ASC;

