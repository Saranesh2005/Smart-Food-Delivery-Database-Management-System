select *
from customers;

select *
from orders
where grand_total > 1000;

select distinct payment_method
from payments;

select *
from restaurants
order by rating desc;

select *
from menu_items
order by price desc
limit 10;

select *
from customers
where customer_name like 'A%';

select *
from orders
where grand_total between 500 and 1000;

select *
from restaurants
where city_id in (1,3,5);

select *
from delivery_partners
where city_id not in (2,4);

select *
from orders
where coupon_id is null;

select *
from orders
where coupon_id is not null;

select count(*) as total_customers
from customers;

select sum(grand_total) as total_revenue
from orders;

select avg(rating) as average_rating
from restaurants;

select min(price) as lowest_price
from menu_items;

select max(grand_total) as highest_order_value
from orders;

select customer_name as Customer_Name
from customers;

select concat(restaurant_name, ' - ', owner_name) as restaurant_details
from restaurants;

select upper(restaurant_name) as Restaurant_Name
from restaurants;

select restaurant_name,
       length(restaurant_name) as name_length,
       round(rating,1) as round_rating
from restaurants;