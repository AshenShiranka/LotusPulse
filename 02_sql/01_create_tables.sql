-- LotusPulse PostgreSQL Schema
-- Creates normalized tables for visitor ticketing and event hall operations

DROP TABLE IF EXISTS event_bookings;
DROP TABLE IF EXISTS event_halls;
DROP TABLE IF EXISTS visitor_tickets;
DROP TABLE IF EXISTS ticket_categories;

CREATE TABLE ticket_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(60) NOT NULL UNIQUE,
    visitor_segment VARCHAR(20) NOT NULL CHECK (visitor_segment IN ('Local', 'Foreign')),
    ticket_tier VARCHAR(20) NOT NULL CHECK (ticket_tier IN ('Standard', 'VIP')),
    unit_price_lkr NUMERIC(12, 2) NOT NULL CHECK (unit_price_lkr >= 0)
);

CREATE TABLE visitor_tickets (
    ticket_id SERIAL PRIMARY KEY,
    visit_date DATE NOT NULL,
    entry_time TIME NOT NULL,
    category_id INT NOT NULL REFERENCES ticket_categories(category_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    booking_channel VARCHAR(30) NOT NULL CHECK (booking_channel IN ('Online', 'Counter', 'Tour Operator')),
    queue_wait_mins NUMERIC(6, 2) NOT NULL CHECK (queue_wait_mins >= 0),
    total_amount_lkr NUMERIC(14, 2) NOT NULL CHECK (total_amount_lkr >= 0)
);

CREATE TABLE event_halls (
    hall_id SERIAL PRIMARY KEY,
    hall_name VARCHAR(80) NOT NULL UNIQUE,
    max_capacity INT NOT NULL CHECK (max_capacity > 0),
    hourly_rate_lkr NUMERIC(12, 2) NOT NULL CHECK (hourly_rate_lkr >= 0)
);

CREATE TABLE event_bookings (
    booking_id SERIAL PRIMARY KEY,
    hall_id INT NOT NULL REFERENCES event_halls(hall_id),
    event_type VARCHAR(40) NOT NULL CHECK (event_type IN ('Corporate Summit', 'Tech Conference', 'Exhibition', 'Private Banquet')),
    event_date DATE NOT NULL,
    duration_hours NUMERIC(4, 1) NOT NULL CHECK (duration_hours > 0),
    attendee_count INT NOT NULL CHECK (attendee_count >= 0),
    booking_status VARCHAR(20) NOT NULL CHECK (booking_status IN ('Completed', 'Cancelled')),
    revenue_lkr NUMERIC(14, 2) NOT NULL CHECK (revenue_lkr >= 0)
);

INSERT INTO ticket_categories (category_name, visitor_segment, ticket_tier, unit_price_lkr) VALUES
('Local Adult Standard', 'Local', 'Standard', 2000.00),
('Local Child Standard', 'Local', 'Standard', 1000.00),
('Local VIP Fast-Track', 'Local', 'VIP', 5000.00),
('Foreign Adult Standard', 'Foreign', 'Standard', 7500.00),
('Foreign VIP Fast-Track', 'Foreign', 'VIP', 15000.00);

INSERT INTO event_halls (hall_name, max_capacity, hourly_rate_lkr) VALUES
('Grand Sky Ballroom', 800, 120000.00),
('Skyline Conference Hall', 250, 55000.00),
('Open Arena', 2000, 150000.00);