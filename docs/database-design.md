# Database design

A flight number identifies a recurring service. Its departure on a particular date has its own gate, aircraft, status and delay. To trace a reservation in the relational design, start with its passenger name record (PNR) in `Booking`, then follow `(flight_no, date)` to the departure in `FlightInstance`. The same PNR links the fare paid to the passenger's baggage and boarding pass.

[Conceptual ER diagram (PDF)](design/er-diagram.pdf) · [Relational diagram (PDF)](design/relational-schema.pdf) · [Functional dependencies and normalization proof (PDF)](design/functional-dependencies.pdf)

## Relations and identifiers

The identifiers below follow the dependency document. A pair or triple in the identifier column represents one composite key.

| Relation | Identifier | What one row represents |
| --- | --- | --- |
| User | `user_id` | A person's shared account and contact details |
| Passenger | `user_id` | A passenger profile with a document number, loyalty tier and points |
| Employee | `emp_id` | An employee linked to a user, with role, license and access details |
| Airline | `airline_code` | A carrier and its name |
| Aircraft | `aircraft_id` | An aircraft with a model, manufacturer, seat count and owning carrier |
| Seat | `(aircraft_id, seat_no)` | A seat and its cabin class on a specific aircraft |
| Route | `route_id` | A route and its distance. The dependency document also gives its origin and destination |
| Flight | `flight_no` | A recurring service with a route, scheduled times, operating days and aircraft |
| FlightInstance | `(flight_no, date)` | One dated departure, with aircraft, status, gate and delay details |
| AssignedTo | `(emp_id, flight_no, date)` | One employee's assignment to one dated departure |
| FareClass | `class_code` | A travel class with its base fare and baggage allowance |
| Booking | `pnr` | A passenger's reservation for a dated flight, with class, fare, seat, refund amount and waitlist position |
| Transaction | `trans_no` | A financial record linked to a PNR, with amount, type, payment date, status and method |
| Baggage | `bag_id` | A bag linked to a PNR, with weight, oversize flag and excess fee |
| BoardingPass | `pass_no` | A boarding document linked to a PNR, with gate and boarding time |

## What the keys explain

- **Seat numbers repeat across aircraft.** The dependency `(aircraft_id, seat_no) → class` lets two aircraft each have a seat 14C and places each seat in the correct cabin.
- **Operational details change by departure.** The dependency `(flight_no, date) → gate, status, delay_min, delay_reason, aircraft_id` keeps a delay on one date from changing the recurring schedule.
- **A reservation records the agreed fare.** The class code determines the class's base fare and allowance. The PNR determines the total fare recorded for that booking.
- **Assignments recur.** Including the date in the assignment key lets the same employee work the same flight number on successive days.

The supplied proof argues that the 15 relations satisfy BCNF under its stated functional dependencies and its assumption of atomic field values. For example, that assumption matters for `languages` and `days_of_week` if an implementation stores several values in one field.

## Reading the source files together

| Topic | How the sources represent it |
| --- | --- |
| Flight and reservation | The drawSQL model links a PNR to one flight number and date. The conceptual ER diagram draws the Booking–FlightInstance relationship as many-to-many. The SQL examples give each booking one `flight_id` for a dated flight. |
| Route | The drawSQL box lists `route_id` and `distance`. The dependency document adds `origin` and `destination`. The query workbook joins `Flight.origin_id` and `Flight.dest_id` to `Airport`. |
| Crew assignment | The dependency document includes the date in the assignment key. The drawSQL export shows `date` as a column and marks only the employee and flight number with key icons. The workbook records duty minutes in `FlightCrew`. |
| Payment and refund | The ER diagram draws one transaction per booking. The workbook uses separate `Payment` rows so a charge and its refund can appear in the same PNR history. |
| Waitlist and loyalty | The design records a waitlist position on the booking and a points balance on the passenger. The workbook also has `Waitlist` and `LoyaltyTransaction` rows for queue and mileage activity. |

Use the diagrams for the design review and the workbook's table and column names when reading its queries.
