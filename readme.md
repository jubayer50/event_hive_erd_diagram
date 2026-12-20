# EventHive – Database Design & SQL Queries

---

### EventHive is an event management database project designed to manage users, events, and ticket bookings using PostgreSQL.

### The project focuses on relational database design, table relationships, data integrity, and SQL queries to retrieve useful information about events, booking history, ticket sales, and revenue.

---

## Database Structure

The database consists of three main tables:

### 1. Users

Stores user account information.

- id – Primary key
- name – User's name
- email – Unique email address
- password – Hashed password
- role – Attendee or organizer
- created_at – Record creation timestamp
- updated_at – Last update timestamp

---

### 2. Events

Stores event information and seat availability.

- id – Primary key
- title – Event title
- description – Event description
- category – Event category
- date – Event date and time
- location – Event location
- total_seats – Total event capacity
- available_seats – Currently available seats
- price – Price per ticket
- organizer_id – Foreign key referencing users
- created_at – Record creation timestamp
- updated_at – Last update timestamp

---

### 3. Bookings

Stores ticket booking information and booking history.

- id – Primary key
- event_id – Foreign key referencing events
- attendee_id – Foreign key referencing users
- tickets_booked – Number of tickets booked
- total_price – Total booking amount
- status – Confirmed or cancelled
- created_at – Record creation timestamp
- updated_at – Last update timestamp

---

# Entity Relationship Diagram (ERD)

## The database contains three tables connected through primary key and foreign key relationships.

- Users → Events: One user can organize multiple events.
- Users → Bookings: One user can make multiple bookings.
- Events → Bookings: One event can have multiple bookings.

The many-to-many relationship between users and events is represented through the bookings table.

## ERD Diagram picture

<img width="1914" height="802" alt="image" src="https://github.com/user-attachments/assets/9ecfc135-d232-43b5-a5bc-5302e169088e" />

---

## SQL Queries

The project includes four SQL queries to retrieve meaningful information from the database.

### Query 1: Booking History

Retrieves booking information, attendee names, event details, ticket quantities, original booking totals, and booking statuses using INNER JOIN.

## Query 2: Events with No Booking History

Finds events that have never received a booking using NOT EXISTS, including the distinction between events with no bookings and events with cancelled booking history.

## Query 3: Available Tech Events

Retrieves upcoming tech events with available seats using WHERE, AND, and ORDER BY, based on a fixed date and time.

## Query 4: Ticket Sales and Revenue

Reports events with more than two confirmed bookings, including confirmed booking count, total tickets sold, and revenue using WHERE, GROUP BY, HAVING, COUNT, and SUM.

## Viva Question Topics

The viva preparation covers the following database concepts:

- Primary Keys: Uniqueness, identification of records, and key constraints.
- Foreign Keys: Referential integrity and relationships between tables.
- WHERE vs HAVING: Filtering individual rows and grouped results.
- INNER JOIN vs LEFT JOIN: Retrieving matching records and handling unmatched records from the left table.

---

### ERD diagram link: https://drawsql.app/draw?t=a9e45e23-6e14-4859-b758-c2f550c28216&view=1

### Viva question video link: https://drive.google.com/drive/folders/1J2fKuHt9F49Mr6Ds1ZkxOU_BWKLsjnaF?usp=sharing
