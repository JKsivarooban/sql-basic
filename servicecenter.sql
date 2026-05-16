create database service_center;
use service_center;
create table customer_details(
cus_name varchar(30),
cus_location varchar(30),
cus_mobile_no varchar(10),
cus_problem varchar(500)
);
select * from customer_details;
alter table customer_details
add constraint unique( cus_mobile_no);
insert into  customer_details
values("yuvaraj","namakkal","8521234567","problem on processor"),
("shahid","trichy","8745689740","problem on touchpad"),
("rooban","karur","6381874108","problem on display");
alter table customer_details
add column price int;
set sql_safe_updates = 0;
update customer_details
set price = "2000"
where cus_problem = "problem on processor" ;
update customer_details
set price = "4000"
where cus_problem = "problem on display" ;
update customer_details
set price = "6000"
where cus_problem = "problem on touchpad" ;
update customer_details
set price = "3000"
where cus_problem = "problem on battery" ;
select * from customer_details where price < 4000;
alter table customer_details
rename column cus_name to Customers;
select cus_location as Location , cus_mobile_no as Mobile_Number , cus_problem as Problems, price as Cash_Amount from customer_details where price <= 6000;