use EventBooking;

-- Query 1 - Promotional campaign
-- Business problem: The marketing department wants to identify music and sports events scheduled in January 2027 to plan targeted promotional campaigns.
-- Query type: SELECT - WHERE, IN, BETWEEN and ORDER BY
select event_id, event_name, category, venue, event_date
from events
where category in ('Music', 'Sports')
and event_date between '2027-01-01' and '2027-01-31'
order by event_date;

-- Query 2 - Affordable ticket recommendations
-- Business problem: The company wants to recommend ticket categories priced between INR 1,000 and 2,500 that have at least 50 tickets available.
-- Query type: SELECT - WHERE, BETWEEN, AND and ORDER BY
select ticket_type_id, event_id, type_name, price,
       available_tickets
from ticket_types
where price between 1000 and 2500
and available_tickets >= 50
order by price;

-- Query 3 - Card payment settlement
-- Business problem: The finance department wants to review successful card transactions exceeding INR 4,000 for reconciliation and payment settlement.
-- Query type: SELECT - WHERE, AND and ORDER BY
select payment_id, booking_id, payment_method, amount
from payments
where payment_method = 'Card'
and payment_status = 'Success'
and amount > 4000
order by amount desc;

-- Query 4 - Financial performance analysis
-- Business problem: Management wants to calculate total successful transactions, total revenue, average transaction value and the highest transaction amount.
-- Query type: Aggregate functions - COUNT, SUM, AVG and MAX
select count(payment_id) as total_transactions,
       sum(amount) as total_revenue,
       avg(amount) as average_transaction,
       max(amount) as highest_transaction
from payments
where payment_status = 'Success';

-- Query 5 - Ticket inventory analysis
-- Business problem: The operations department wants to determine the total ticket capacity, number of tickets sold, remaining availability and overall sales percentage.
-- Query type: Aggregate functions - SUM and arithmetic
select sum(total_tickets) as total_capacity,
       sum(available_tickets) as tickets_available,
       sum(total_tickets - available_tickets) as tickets_sold,
       100.0 * sum(total_tickets - available_tickets) / sum(total_tickets) as sold_percentage
from ticket_types;

-- Query 6 - Customer loyalty analysis
-- Business problem: The company wants to reward customers who have completed more than one confirmed booking and spent more than INR 10,000 through successful payments.
-- Query type: GROUP BY and HAVING
select c.customer_id, c.name,
       count(b.booking_id) as total_bookings,
       sum(p.amount) as total_spending
from customers c
inner join bookings b on c.customer_id = b.customer_id
inner join payments p on b.booking_id = p.booking_id
where b.status = 'Confirmed'
and p.payment_status = 'Success'
group by c.customer_id, c.name
having count(b.booking_id) > 1
and sum(p.amount) > 10000
order by total_spending desc;

-- Query 7 - High-revenue event analysis
-- Business problem: Management wants to identify events that have generated more than INR 10,000 through confirmed and successfully paid bookings to decide where to invest and promote.
-- Query type: GROUP BY and HAVING with INNER JOIN
select e.event_id, e.event_name,
       sum(d.quantity) as tickets_sold,
       sum(d.quantity * d.unit_price) as total_revenue
from events e
inner join ticket_types t on e.event_id = t.event_id
inner join booking_details d on t.ticket_type_id = d.ticket_type_id
inner join bookings b on d.booking_id = b.booking_id
inner join payments p on b.booking_id = p.booking_id
where b.status = 'Confirmed'
and p.payment_status = 'Success'
group by e.event_id, e.event_name
having sum(d.quantity * d.unit_price) > 10000
order by total_revenue desc;

-- Query 8 - Customer booking receipt
-- Business problem: A customer has requested a detailed receipt for booking ID 6, including customer name, event, ticket categories, quantities, individual ticket prices and the cost of each category.
-- Query type: Multiple INNER JOINs
select b.booking_id, c.name, e.event_name,
       t.type_name, d.quantity, d.unit_price,
       d.quantity * d.unit_price as total_price
from customers c
inner join bookings b on c.customer_id = b.customer_id
inner join booking_details d on b.booking_id = d.booking_id
inner join ticket_types t on d.ticket_type_id = t.ticket_type_id
inner join events e on t.event_id = e.event_id
where b.booking_id = 6
order by t.ticket_type_id;

-- Query 9 - Failed payment investigation
-- Business problem: The customer support department wants to identify customers whose payments have failed and review their contact details, booking status, attempted amount and payment method to recover potential sales.
-- Query type: INNER JOIN with WHERE
select c.customer_id, c.name, c.email, c.phone,
       b.booking_id, b.status,
       p.amount, p.payment_method
from customers c
inner join bookings b on c.customer_id = b.customer_id
inner join payments p on b.booking_id = p.booking_id
where p.payment_status = 'Failed'
order by p.amount desc;

-- Query 10 - Inactive customer identification
-- Business problem: The marketing department wants to identify registered customers who have never made a booking so that they can receive first-booking discounts.
-- Query type: LEFT JOIN with IS NULL
select c.customer_id, c.name, c.email, c.phone
from customers c
left join bookings b on c.customer_id = b.customer_id
where b.booking_id is null
order by c.customer_id;

-- Query 11 - Premium ticket pricing analysis
-- Business problem: The pricing department wants to identify ticket categories priced above the average ticket price and their remaining availability to evaluate premium offerings.
-- Query type: Subquery with aggregate function
select e.event_name, t.type_name, t.price,
       t.available_tickets
from ticket_types t
inner join events e on t.event_id = e.event_id
where t.price > (select avg(price) from ticket_types)
order by t.price desc;

-- Query 12 - High-value customer identification
-- Business problem: Management wants to identify customers who have made successful payments exceeding the average successful transaction amount for premium event recommendations.
-- Query type: Subquery with INNER JOIN
select c.name, b.booking_id, p.amount,
       p.payment_method
from customers c
inner join bookings b on c.customer_id = b.customer_id
inner join payments p on b.booking_id = p.booking_id
where p.payment_status = 'Success'
and p.amount > (select avg(amount) from payments where payment_status = 'Success')
order by p.amount desc;
