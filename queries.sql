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