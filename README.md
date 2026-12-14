# Skyline Airline Reservation System

Skyline is an academic database project that follows an airline reservation from flight search through boarding and payment. It models how a recurring flight becomes a dated departure, how a passenger reserves a seat on that departure, and how staff trace bags, charges and refunds back to the booking's passenger name record (PNR).

## Explore the project

| Start here | What you'll find |
| --- | --- |
| [Functional requirements](docs/functional-requirements.md) | 13 passenger, staff and reporting requirements, each with an acceptance check and supporting evidence |
| [Conceptual ER diagram (PDF)](docs/design/er-diagram.pdf) | Entities, attributes and cardinalities for passengers, flights, bookings and airport operations |
| [Relational schema (PDF)](docs/design/relational-schema.pdf) · [Design notes](docs/database-design.md) | A guide to the 15 relations, their identifiers and the joins behind a reservation |
| [Functional dependencies and normalization (PDF)](docs/design/functional-dependencies.pdf) | Single-column and composite determinants, with the project's analysis from 1NF through BCNF |
| [SQL workbook and sample data](docs/sql/README.md) | 18 indexed queries covering fare search, crew duty, refunds, waitlists, occupancy and revenue |
| [Résumé project entry](docs/resume.md) | A short description of the team's database design and SQL work |

## Try a booking lookup

From the repository root, run this command with the SQLite command-line client. It loads the sample data in memory and looks up reservation `ABC123`.

```sh
sqlite3 -header -column :memory: ".read docs/sql/sample-database.sql" ".read docs/sql/booking-lookup.sql"
```

| PNR | Flight | Route | Seat | Check-in | Fare | Baggage |
| --- | --- | --- | --- | --- | --- | --- |
| ABC123 | AI101 | DEL → BOM | 14C | Checked In | INR 5,310 | 2 pieces, 29.5 kg |

The lookup joins the booking to its passenger, flight and two airports. A left join to baggage keeps a reservation visible even when the passenger has no bags. Change the PNR in the [lookup query](docs/sql/booking-lookup.sql) to inspect another booking.

## Read the relational diagram

[![Relational schema showing Booking connected to Passenger, FlightInstance, FareClass, Transaction, Baggage and BoardingPass](docs/design/relational-schema.png)](docs/design/relational-schema.pdf)

Start at **Booking** in the middle. Follow `user_id` to the passenger and `(flight_no, date)` to the specific departure. Follow `pnr` in the other direction to find baggage, the boarding pass and the transaction. A flight can therefore recur on several dates while each departure carries its own gate, status and delay.

The SQL workbook represents a dated departure directly in `Flight` and links records by numeric IDs. Use its SQLite companion for the example above. The [design notes](docs/database-design.md) explain where the workbook, the conceptual ER diagram and the relational schema differ.
