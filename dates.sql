create table saved_dates(
my_date DATE,
my_time TIME,
my_data_time datetime
);

select * from saved_dates;

insert into saved_dates values (current_date(), current_time(), now());

insert into saved_dates values (current_date() - interval 1 day, current_time() - interval 1 hour, now())

