use EventBooking;

call BookTickets(10, 1, 2, false);
select available_tickets from ticket_types where ticket_type_id = 1;
select count(*) from bookings;
select count(*) from booking_details;
select count(*) from payments;
