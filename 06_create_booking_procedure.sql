use EventBooking;
drop procedure if exists BookTickets;
delimiter $$
create procedure BookTickets(
    in p_customer int, in p_ticket int, in p_quantity int,
    in p_confirm_payment boolean
)
begin
    declare v_available int default null;
    declare v_price decimal(10,2);
    declare v_booking int;
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;
    start transaction;
    select available_tickets, price into v_available, v_price
    from ticket_types where ticket_type_id = p_ticket for update;
    if v_available is null or p_quantity is null or p_quantity <= 0
        or p_quantity > v_available then
        signal sqlstate '45000' set message_text =
    'Invalid quantity or insufficient tickets';
    end if;
    insert into bookings (customer_id, booking_date, status)
    values (p_customer, '2026-12-06', 'Pending');
    set v_booking = last_insert_id();
    insert into booking_details (booking_id, ticket_type_id, quantity,
    unit_price)
    values (v_booking, p_ticket, p_quantity, v_price);
    update ticket_types set available_tickets = available_tickets -
    p_quantity
    where ticket_type_id = p_ticket;
    if p_confirm_payment then
        insert into payments (booking_id, amount, payment_method,
    payment_status)
        values (v_booking, p_quantity * v_price, 'UPI', 'Success');
        update bookings set status = 'Confirmed' where booking_id =
    v_booking;
        commit;
        select 'COMMITTED' as outcome, v_booking as booking_id;
    else
        rollback;
        select 'ROLLED BACK' as outcome;
    end if;
end$$
delimiter ;
