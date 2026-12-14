use EventBooking;

start transaction;
select available_tickets from ticket_types
where ticket_type_id = 1 for update;

-- Run commit only after session B has started waiting.
commit;
