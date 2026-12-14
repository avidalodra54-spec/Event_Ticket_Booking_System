use EventBooking;

call BookTickets(9, 1, 3, true);
select available_tickets from ticket_types where ticket_type_id = 1;
select count(*) from bookings;
select count(*) from booking_details;
select count(*) from payments;
select sum(amount) from payments where payment_status = 'Success';
