-- Expected error 3819; execute separately.
use EventBooking;

insert into ticket_types
(event_id, type_name, price, total_tickets, available_tickets)
values (1, 'Invalid', -100, 10, 10);
