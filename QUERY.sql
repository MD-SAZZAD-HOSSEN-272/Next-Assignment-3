
create database tickete_booking

create table users (
  user_id serial primary key,
  full_name varchar(100) not null,
  email varchar(100) unique not null,
  role varchar(50) not null,
  phone_number varchar(20),
  check (role in ('Football Fan', 'Ticket Manager'))
)


create table matches (
  match_id int primary key,
  fixture varchar(100) not null,
  tournament_category varchar(100) not null,
  base_ticket_price decimal (10, 2) not null,
  match_status varchar(50) not null,
  check(base_ticket_price >= 0),
  check ( match_status in (
            'Available',
            'Selling Fast',
            'Sold Out',
            'Postponed'
        ))
)


create table bookings (
  booking_id int primary key,
  user_id int references users(user_id) not null,
  match_id int references matches(match_id) not null,
  seat_number varchar(20) ,
  payment_status varchar(50),
  total_cost decimal(10, 2) not null,
  check (total_cost >= 0),
  check (payment_status in (
            'Pending',
            'Confirmed',
            'Cancelled',
            'Refunded'
        )
        or payment_status is null)
)



insert into users
values
(1,'Tanvir Rahman','tanvir@mail.com','Football Fan','+8801711111111'),
(2,'Asif Haque','asif@mail.com','Football Fan','+8801722222222'),
(3,'Sajjad Rahman','sajjad@mail.com','Ticket Manager','+8801733333333'),
(4,'Jannat Ara','jannat@mail.com','Football Fan',NULL);


insert into matches
values 
(101,'Real Madrid vs Barcelona','Champions League',150,'Available'),
(102,'Man City vs Liverpool','Premier League',120,'Selling Fast'),
(103,'Bayern Munich vs PSG','Champions League',130,'Available'),
(104,'AC Milan vs Inter Milan','Serie A',90,'Sold Out'),
(105,'Juventus vs Roma','Serie A',80,'Available');

insert into bookings 
values 
(501,1,101,'A-12','Confirmed',150),
(502,1,102,'B-04','Confirmed',120),
(503,2,101,'A-13','Confirmed',150),
(504,2,101,NULL,NULL,150),
(505,3,102,'C-20','Pending',120);

select match_id, fixture, base_ticket_price from matches
where tournament_category = 'Champions League' and  match_status = 'Available'

select user_id, full_name, email from users 
where full_name ilike 'tanvir%' or full_name ilike '%Haque'

select booking_id, user_id, match_id, coalesce(payment_status, 'Action Required') as systematic_status
from bookings
where payment_status is null

select bookings.booking_id, users.full_name, matches.fixture, round(bookings.total_cost)
from bookings inner join users on bookings.user_id = users.user_id
inner join matches on bookings.match_id = matches.match_id

select users.user_id, users.full_name, bookings.booking_id from users
left join bookings on users.user_id = bookings.user_id

select booking_id, match_id, round(total_cost)
from bookings
where total_cost > (select avg(total_cost) from bookings)

select match_id, fixture, base_ticket_price from matches
order by base_ticket_price desc offset 1 limit 2
