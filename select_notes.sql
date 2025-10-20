use cmp_kecrocker;
 
select * from employees;
 
select first_name,last_name from employees;
 
select last_name,first_name from employees;
 
-- change how columns are shown
 
select first_name student_first_name,last_name student_last_name from employees;
 
 
-- filter results
-- use WHERE clause
select first_name,last_name from employees where employee_id = 1;
 
-- find someone by first name
select * from employees where first_name = "Noah";
 
 
select * from employees where hourly_pay > 1; -- > < >= <= (<> and !=)
 
select * from employees where hire_date <= "2025-06-09";
 
select * from employees where last_name <> "Klins";
 
select * from employees where last_name != "Klins";
 
select * from employees where hire_date is null;
 
select * from employees where hire_date is not null;
-- multiple conditions -use and/or
select * from employees where hourly_pay >1 and hire_date is null;
 
select * from employees where hire_date is null or hire_date> "2025-10-01";
-- wildcards in text
 
-- employees with name start with j
 
select * from employees where first_name like "j%"; -- like and "%"(0 or many characters)
 
-- end in k 
select * from employees where last_name like "%k";
 
-- last name starts with c and has e
select * from employees where last_name like "c%e%";
 
-- more notes on LIKE
-- single char check 
-- find all with name with lins 
select * from employees where last_name like "_lins";