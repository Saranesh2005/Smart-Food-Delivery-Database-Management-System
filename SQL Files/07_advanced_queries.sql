create view customer_order_view as
select c.customer_name,o.order_id,o.order_date,o.grand_total
from customers c
inner join orders o
on c.customer_id=o.customer_id;

select * from customer_order_view;

create view customer_revenue_view as
select r.restaurant_name,sum(o.grand_total) as total_revenue
from restaurants r
inner join orders o
on r.restaurant_id=o.restaurant_id
group by r.restaurant_name;

select * from customer_revenue_view;

select order_id,grand_total,
row_number() over(order by grand_total desc) as row_num
from orders;

select restaurant_name,rating,
rank() over(order by rating desc) as restaurant_rank
from restaurants;

select restaurant_name,rating,
dense_rank() over(order by rating desc) as restaurant_dense_rank
from restaurants;

select customer_name as name
from customers
union
select restaurant_name
from restaurants;

select customer_name as name
from customers
union all
select restaurant_name
from restaurants;

select customer_name
from customers c
where exists(
select 1
from orders o
where c.customer_id=o.customer_id);

select customer_name
from customers c
where not exists(
select 1
from orders o
where c.customer_id=o.customer_id);


delimiter //
create procedure getallorders()
begin
select *
from orders;
end //
delimiter ;

call getallorders();


delimiter //
create procedure getcustomerid(in cust_id int)
begin
select *
from customers
where customer_id=cust_id;
end //
delimiter ;

call getcustomerid(777);


delimiter //
create function calculategrandtotal(
total decimal(10,2),
delivery decimal(10,2),
tax decimal(10,2),
discount decimal(10,2))
returns decimal(10,2)
deterministic
begin
return total+delivery+tax-discount;
end //
delimiter ;

select order_id,
total_amount,
calculategrandtotal(
total_amount,
delivery_fee,
tax_amount,
discount_amount) as calculated_grandtotal
from orders;

create table customer_backup(
customer_id int,
customer_name varchar(100),
email varchar(100)
);

delimiter //
create trigger customerbackup
after insert on customers
for each row
begin
insert into customer_backup(customer_id,customer_name,email)
values(new.customer_id,new.customer_name,new.email);
end //
delimiter ;
insert into customers(customer_name,email,phone,gender,dob,address)
values("Mathi","mathi99@gmail.com",9876564345,"male",null,"rainbow street, kum");

select *
from customer_backup;


delimiter //
create trigger customerupdatebackup
after update on customers
for each row
begin
insert into customer_backup(customer_id,customer_name,email)
values(new.customer_id,new.customer_name,new.email);
end //
delimiter ;
update customers set customer_name="Mathivanan"
where customer_name="Mathi";

select *
from customer_backup;


delimiter //
create trigger customerdeletebackup
after delete on customers
for each row
begin
insert into customer_backup(customer_id,customer_name,email)
values(old.customer_id,old.customer_name,old.email);
end //
delimiter ;
delete from customers
where customer_id=1001;

select *
from customer_backup;


create index idx_customer_id
on orders(customer_id);
show index from orders;

select * from orders
where customer_id=805;


start transaction;
update payments
set payment_status="completed"
where payment_id=1;
commit;
select *from payments
where payment_id=1;


select customer_id,
order_id,
grand_total,
row_number() over(partition by customer_id order by grand_total) as order_rank
from orders;


start transaction;
update payments
set payment_status="completed"
where payment_id=1;
savepoint sp1;
update payments set payment_status="failed"
where payment_id=2;
rollback to sp1;
commit;
select * from payments
where payment_id in (1,2);


create user "testuser"@"localhost"
identified by "1234";
grant select
on orders
to "testuser"@"localhost";
show grants for "testuser"@"localhost";
revoke select
on orders
from "testuser"@"localhost";
show grants for "testuser"@"localhost";