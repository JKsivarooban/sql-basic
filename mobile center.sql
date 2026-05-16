create database customers;
use customers;
create table cus_details(
cus_name varchar(50),
cus_id int primary key auto_increment,
cus_location varchar(30)
);
select * from cus_details;
create table tran_details(
trans_id int primary key auto_increment,
amount decimal(5,2),
customer_id int,
foreign key(customer_id) references cus_details(cus_id)
);
select * from tran_details;
drop table tran_details;
