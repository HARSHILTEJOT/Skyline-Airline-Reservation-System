# Functional requirements

These requirements describe what passengers, reservation staff and airline operations staff need from the database. The evidence column points to a field or numbered SQL example. The checks describe observable outcomes for a future implementation.

[Database design](database-design.md) · [SQL examples](sql/)

| ID | Actor and requirement | Acceptance check | Design or query evidence |
| --- | --- | --- | --- |
| FR-01 | Reservation staff must maintain passenger contact and loyalty details. | Looking up a passenger returns their profile, tier and current points balance. | User, Passenger · Q4, Q17 |
| FR-02 | A passenger must be able to compare upcoming economy flights on a route. | For a DEL–BOM search, show future eligible departures in ascending fare order with available economy seats calculated from capacity and confirmed bookings. | Q1 |
| FR-03 | Reservation staff must record a passenger's booking for a dated flight and retrieve it by PNR. | A PNR lookup identifies the passenger, route, cabin, seat and fare. A passenger-history lookup lists their bookings by departure date. | Booking, FlightInstance, FareClass · Q2, Q4 |
| FR-04 | Finance staff must trace a charge and any refund to a booking. | A PNR history lists transactions in date order. A refund worklist shows pending or processing refunds and the age of each request. | Transaction · Q3, Q16 |
| FR-05 | Check-in staff must record baggage against its booking. | A booking with two bags shows two pieces. A flight baggage report lists each bag's weight, allowance and excess fee. | Baggage, FareClass · Q2, Q5, Q8 |
| FR-06 | Gate staff must identify passengers for boarding and monitor their progress. | The boarding pass records a gate and time. The flight manifest lists confirmed passengers by seat and shows check-in status. | BoardingPass · Q5, Q9 |
| FR-07 | Operations staff must track dated departures and assess delays. | For a departure delayed by more than 60 minutes, report the delay reason, affected confirmed passengers and count of other eligible same-route departures that day. | FlightInstance · Q10, Q18 |
| FR-08 | Crew schedulers must assign employees to departures and review duty time. | An employee schedule lists assignments in the next 14 days. A duty report compares accumulated minutes with the example threshold. | AssignedTo · Q6, Q7 |
| FR-09 | Inventory staff must compare confirmed bookings with cabin capacity. | For each cabin with confirmations, compute load factor. Flag a cabin when confirmations exceed its seat count and include its waiting count. | Aircraft, Seat · Q11, Q13 |
| FR-10 | Reservation staff must be able to identify the next passenger on a cabin waitlist. | For one flight and cabin, list waiting passengers by loyalty tier, then by queue time within the tier. | Booking.waitlist_pos · Q12 |
| FR-11 | Loyalty staff must review a passenger's mileage activity. | Show miles earned, miles redeemed and the stored balance. Each mileage transaction contributes once, including when the passenger has several bookings. | Passenger · Q17 |
| FR-12 | Revenue analysts must summarize confirmed bookings by airline and cabin. | Sum the base fare, taxes and ancillary fees once per booking, and each excess baggage fee once per bag. | Q14 |
| FR-13 | Network planners must identify busy routes. | Rank up to ten origin–destination pairs by confirmed bookings made in the reporting window and show the distinct flight count. | Q15 |

## Interpreting report results

Q7 uses 850 and 1,000 minutes as project thresholds. Q12 returns a priority order for staff to review. Applying a promotion would require a separate booking update.

Two acceptance checks require care when adapting the workbook. Q14 joins bookings to individual bags, which can repeat a fare for every bag. Aggregate fees by booking before joining. Q17 joins bookings and mileage transactions independently by passenger, which can repeat miles for every confirmed booking. Aggregate the two sets by passenger before combining their totals.
