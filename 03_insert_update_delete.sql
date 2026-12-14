use EventBooking;

insert into customers (customer_id, name, email, phone)
values (99, 'Test Customer', 'test@example.com', '9000000099');
select * from customers where customer_id = 99;

update customers set phone = '9111111199'
where customer_id = 99;
select * from customers where customer_id = 99;

delete from customers where customer_id = 99;
select * from customers where customer_id = 99;
