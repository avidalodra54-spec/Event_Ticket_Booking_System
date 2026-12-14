-- Expected error 1452; execute separately.
use EventBooking;

insert into bookings (customer_id, booking_date, status)
values (9999, '2026-12-06', 'Pending');
