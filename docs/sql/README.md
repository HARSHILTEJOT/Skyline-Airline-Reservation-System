# SQL workbook

The workbook follows airline reservations from a fare search to boarding and settlement. Its examples use a 13-table reporting schema with dated flight rows, cabin capacities, booking statuses and a payment history. The [database design notes](../database-design.md) explain its relationship to the 15-relation drawSQL diagram.

[18 SQL queries (PDF)](queries.pdf) · [Sample INSERT statements (PDF)](sample-inserts.pdf) · [SQLite schema and sample rows](sample-database.sql) · [SQLite booking lookup](booking-lookup.sql)

## Try the sample data

From the repository root, open an in-memory database with the SQLite command-line client.

```sh
sqlite3 -header -column :memory: ".read docs/sql/sample-database.sql" ".read docs/sql/booking-lookup.sql"
```

For PNR `ABC123`, the result is flight AI101 from DEL to BOM, seat 14C, two bags weighing 29.5 kg together, and zero excess fees. Passenger fields and transaction references use fictional values in this public edition.

## Query index

| Query | Question |
| --- | --- |
| Q1 | Which upcoming DEL–BOM economy flights have the lowest fares, and how many seats remain? |
| Q2 | What itinerary, seat, fare and baggage belong to a PNR? |
| Q3 | Which charges and refunds were recorded against a PNR? |
| Q4 | What bookings are associated with a passenger's email? |
| Q5 | Who appears on the confirmed passenger manifest, and how much baggage has each passenger checked or carried? |
| Q6 | Which flights is a crew member assigned in the next 14 days? |
| Q7 | How many duty minutes appear for active crew against the workbook's example cap? |
| Q8 | Which bags exceed their allowance, and what excess fees were recorded? |
| Q9 | How far has boarding progressed for departures from DEL today? |
| Q10 | What is today's flight status, delay and confirmed passenger count? |
| Q11 | Where do confirmed bookings exceed a cabin's capacity? |
| Q12 | Who is next in the waitlist order for a given flight and cabin? |
| Q13 | What percentage of each booked cabin's capacity is confirmed? |
| Q14 | How is revenue distributed across base fares, taxes, ancillary fees and baggage fees? |
| Q15 | Which ten routes have the most confirmed bookings made in the last 90 days? |
| Q16 | Which refunds are pending or processing, and how old are the requests? |
| Q17 | How many miles has each passenger earned or redeemed, and what balance is recorded? |
| Q18 | Which departures are delayed more than an hour, how many passengers are affected, and how many other same-route flights are scheduled today? |

## Using the examples

The PDF preserves the workbook's query logic and SQL dialect, including PostgreSQL-style date arithmetic in Q6, Q7, Q15 and Q16. The two linked `.sql` files run together in SQLite. The flight sample covers April 10–14, 2026, so use a reference date in that period when exploring time-relative examples.

Q9's `total_confirmed` expression counts all joined bookings. Filter the denominator and status counts to the intended population before interpreting a boarding percentage. Q14 and Q17 can multiply totals when several bags or mileage transactions join to the same booking or passenger. The [functional requirements](../functional-requirements.md) describe the intended totals.
