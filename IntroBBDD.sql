--1
SELECT flight_id, status
FROM flights
WHERE status = 'On Time';

--2
SELECT *
FROM bookings
WHERE total_amount > 1000000;

--3
SELECT *
FROM aircrafts_data;

--4
SELECT flight_id
FROM flights
WHERE aircraft_code = '733';

--5
SELECT *
FROM tickets
WHERE passenger_name ILIKE 'Irina%';

--6
SELECT city, COUNT(*) AS num_airports
FROM airports_data
GROUP BY city
HAVING COUNT(*) > 1
ORDER BY num_airports DESC, city;

--7
SELECT aircraft_code, COUNT(*) AS num_flights
FROM flights
GROUP BY aircraft_code
ORDER BY num_flights DESC;

--8
SELECT b.book_ref, COUNT(t.ticket_no) AS num_tickets
FROM bookings b 
JOIN tickets t ON t.book_ref = b.book_ref
GROUP BY b.book_ref
HAVING COUNT(t.ticket_no) > 1
ORDER BY num_tickets DESC, b.book_ref;

--9
SELECT flight_id, flight_no, scheduled_departure, actual_departure, (actual_departure - scheduled_departure) AS delay
FROM flights
WHERE actual_departure IS NOT NULL AND actual_departure - scheduled_departure > INTERVAL '1 hour'
ORDER BY delay DESC;