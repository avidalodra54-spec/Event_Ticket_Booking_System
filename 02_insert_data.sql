use EventBooking;
start transaction;

insert into customers (customer_id, name, email, phone) values
(1, 'Rahul Mehta', 'rahul.mehta@example.com', '9000000001'),
(2, 'Priya Shah', 'priya.shah@example.com', '9000000002'),
(3, 'Aman Patel', 'aman.patel@example.com', '9000000003'),
(4, 'Neha Rao', 'neha.rao@example.com', '9000000004'),
(5, 'Karan Singh', 'karan.singh@example.com', '9000000005'),
(6, 'Isha Jain', 'isha.jain@example.com', '9000000006'),
(7, 'Rohan Das', 'rohan.das@example.com', '9000000007'),
(8, 'Ananya Roy', 'ananya.roy@example.com', '9000000008'),
(9, 'Dev Kapoor', 'dev.kapoor@example.com', '9000000009'),
(10, 'Meera Joshi', 'meera.joshi@example.com', '9000000010');

insert into events (event_id, event_name, category, venue, event_date)
    values
(1, 'Mumbai Music Live', 'Music', 'BKC Grounds', '2027-01-10'),
(2, 'City Cricket Night', 'Sports', 'Wankhede Stadium',
    '2027-01-15'),
(3, 'Laugh Out Loud', 'Comedy', 'City Auditorium', '2027-01-20'),
(4, 'Indie Music Festival', 'Music', 'Festival Grounds',
    '2027-02-01'),
(5, 'Mumbai Football Cup', 'Sports', 'City Sports Arena',
    '2027-02-10');

insert into ticket_types (ticket_type_id, event_id, type_name, price,
    total_tickets, available_tickets) values
(1, 1, 'General', 2000, 100, 93),
(2, 1, 'VIP', 5000, 50, 49),
(3, 2, 'General', 1500, 120, 113),
(4, 2, 'Premium', 3000, 60, 58),
(5, 3, 'General', 800, 80, 75),
(6, 3, 'VIP', 1800, 30, 29),
(7, 4, 'General', 2500, 100, 96),
(8, 4, 'VIP', 6000, 40, 38),
(9, 5, 'General', 1000, 90, 85),
(10, 5, 'Premium', 2200, 50, 49);

insert into bookings (booking_id, customer_id, booking_date, status)
    values
(1, 1, '2026-12-01', 'Confirmed'),
(2, 2, '2026-12-01', 'Confirmed'),
(3, 1, '2026-12-02', 'Confirmed'),
(4, 3, '2026-12-02', 'Confirmed'),
(5, 4, '2026-12-03', 'Confirmed'),
(6, 5, '2026-12-03', 'Confirmed'),
(7, 6, '2026-12-04', 'Confirmed'),
(8, 2, '2026-12-04', 'Confirmed'),
(9, 7, '2026-12-05', 'Confirmed'),
(10, 8, '2026-12-05', 'Cancelled');

insert into booking_details (booking_id, ticket_type_id, quantity,
    unit_price) values
(1, 1, 3, 2000),
(1, 2, 1, 5000),
(2, 3, 4, 1500),
(2, 4, 2, 3000),
(3, 7, 2, 2500),
(4, 5, 3, 800),
(4, 6, 1, 1800),
(5, 1, 4, 2000),
(6, 8, 2, 6000),
(6, 7, 2, 2500),
(7, 9, 5, 1000),
(7, 10, 1, 2200),
(8, 3, 3, 1500),
(9, 5, 2, 800),
(10, 2, 2, 5000);

insert into payments (payment_id, booking_id, amount, payment_method,
    payment_status) values
(1, 1, 11000, 'UPI', 'Success'),
(2, 2, 12000, 'Card', 'Success'),
(3, 3, 5000, 'Net Banking', 'Success'),
(4, 4, 4200, 'UPI', 'Success'),
(5, 5, 8000, 'Card', 'Success'),
(6, 6, 17000, 'Net Banking', 'Success'),
(7, 7, 7200, 'UPI', 'Success'),
(8, 8, 4500, 'Card', 'Success'),
(9, 9, 1600, 'Net Banking', 'Success'),
(10, 10, 10000, 'UPI', 'Failed');
commit;

select * from customers;
select * from events;
select * from ticket_types;
select * from bookings;
select * from booking_details;
select * from payments;
