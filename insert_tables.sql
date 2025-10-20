use cmp_kecrocker;
 
insert into employees values (1,"james","clark",0.067,"2025-06-07") on duplicate key update employee_id = employee_id;
 
select * from employees;
 
insert into employees values
(2,"dakota","kuhn",0.00067,"2025-06-08"),
(3,"noah","prest",5.67, "2025-06-09"),
(4,"thomas","carpenter",900.54,"2025-06-10") on duplicate key update employee_id = employee_id;
 
select * from employees;
 
insert into employees (employee_id,first_name, last_name) values (5,"jordan","klemm")on duplicate key update employee_id = employee_id;
 
insert into employees (last_name,first_name,employee_id,hourly_pay) values ("stempka","william",6,11.00);
 
update employees set hourly_pay = 900.90 where employee_id = 4;
update employees set hourly_pay = .37 where first_name = "dakota";