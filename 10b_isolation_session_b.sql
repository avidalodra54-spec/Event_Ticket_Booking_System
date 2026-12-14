use EventBooking;

start transaction;
select available_tickets from ticket_types
where ticket_type_id = 1 for update;

-- After session A commits and this select returns, release the lock.
rollback;
