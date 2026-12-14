create database if not exists EventBooking;
use EventBooking;

create table customers (
    customer_id int auto_increment primary key,
    name varchar(80) not null,
    email varchar(120) not null unique,
    phone varchar(15) not null
) engine=InnoDB;

create table events (
    event_id int auto_increment primary key,
    event_name varchar(100) not null,
    category varchar(40) not null,
    venue varchar(100) not null,
    event_date date not null
) engine=InnoDB;

create table ticket_types (
    ticket_type_id int auto_increment primary key,
    event_id int not null,
    type_name varchar(30) not null,
    price decimal(10,2) not null,
    total_tickets int not null,
    available_tickets int not null,
    foreign key (event_id) references events(event_id),
    unique (event_id, type_name),
    constraint chk_ticket_price check (price > 0),
    constraint chk_ticket_stock check (total_tickets > 0 and
        available_tickets between 0 and total_tickets)
) engine=InnoDB;

create table bookings (
    booking_id int auto_increment primary key,
    customer_id int not null,
    booking_date date not null,
    status varchar(15) not null default 'Pending',
    foreign key (customer_id) references customers(customer_id),
    check (status in ('Pending', 'Confirmed', 'Cancelled'))
) engine=InnoDB;

create table booking_details (
    booking_id int not null,
    ticket_type_id int not null,
    quantity int not null,
    unit_price decimal(10,2) not null,
    primary key (booking_id, ticket_type_id),
    foreign key (booking_id) references bookings(booking_id),
    foreign key (ticket_type_id) references ticket_types(ticket_type_id),
    check (quantity > 0),
    check (unit_price > 0)
) engine=InnoDB;

create table payments (
    payment_id int auto_increment primary key,
    booking_id int not null unique,
    amount decimal(10,2) not null,
    payment_method varchar(20) not null,
    payment_status varchar(15) not null,
    foreign key (booking_id) references bookings(booking_id),
    check (amount > 0),
    check (payment_method in ('UPI', 'Card', 'Net Banking')),
    check (payment_status in ('Success', 'Failed'))
) engine=InnoDB;

show tables;
