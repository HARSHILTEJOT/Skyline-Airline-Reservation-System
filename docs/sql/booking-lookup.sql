-- Q2 from the reporting workbook, adapted for SQLite.
-- Change the PNR in the WHERE clause to inspect another reservation.
SELECT b.pnr, f.flight_number,
       origin.iata_code AS origin, dest.iata_code AS destination,
       p.first_name || ' ' || p.last_name AS passenger,
       b.cabin_class, b.seat_number, b.check_in_status,
       b.total_amount AS fare_inr,
       COUNT(bag.baggage_id) AS baggage_pieces,
       COALESCE(SUM(bag.weight_kg), 0) AS baggage_kg,
       COALESCE(SUM(bag.excess_fee), 0) AS excess_fee_inr
FROM Booking AS b
JOIN Passenger AS p ON p.passenger_id = b.passenger_id
JOIN Flight AS f ON f.flight_id = b.flight_id
JOIN Airport AS origin ON origin.airport_id = f.origin_id
JOIN Airport AS dest ON dest.airport_id = f.dest_id
LEFT JOIN Baggage AS bag ON bag.booking_id = b.booking_id
WHERE b.pnr = 'ABC123'
GROUP BY b.booking_id, b.pnr, f.flight_number, origin.iata_code, dest.iata_code,
         p.first_name, p.last_name, b.cabin_class, b.seat_number,
         b.check_in_status, b.total_amount;
