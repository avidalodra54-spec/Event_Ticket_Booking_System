use EventBooking;

-- Optional only. Replace the matching numbered query AND business question/output if chosen.
-- Do not add these to the required 12 as duplicates.

-- Alternative to query 5: Find total capacity, remaining tickets and tickets sold (no percentage).
-- Type: Aggregate functions
select sum(total_tickets) as total_capacity,
       sum(available_tickets) as tickets_available,
       sum(total_tickets - available_tickets) as tickets_sold
from ticket_types;

-- Alternative to query 6: Find customers with more than one confirmed booking.
-- Type: GROUP BY and HAVING
select customer_id, count(*) as total_bookings
from bookings
where status = 'Confirmed'
group by customer_id
having count(*) > 1
order by customer_id;

-- Alternative to query 7: Find events with more than five tickets sold using inventory records.
-- Type: GROUP BY and HAVING
select event_id, sum(total_tickets - available_tickets) as tickets_sold
from ticket_types
group by event_id
having sum(total_tickets - available_tickets) > 5
order by event_id;

-- Alternative to query 8: Show ticket categories and quantities for booking 6.
-- Type: INNER JOIN
select t.type_name, d.quantity, d.unit_price
from booking_details d
inner join ticket_types t on d.ticket_type_id = t.ticket_type_id
where d.booking_id = 6
order by t.ticket_type_id;

-- Alternative to query 9: Find bookings with failed payments, including booking status and amount.
-- Type: INNER JOIN
select b.booking_id, b.status, p.amount
from bookings b
inner join payments p on b.booking_id = p.booking_id
where p.payment_status = 'Failed';

-- Alternative to query 12: Find successful payments above the average successful payment amount.
-- Type: Subquery
select booking_id, amount, payment_method
from payments
where payment_status = 'Success'
and amount > (select avg(amount) from payments
              where payment_status = 'Success')
order by amount desc;
