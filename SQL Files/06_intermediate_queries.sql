select c.customer_name,
       o.order_id,
       o.order_date,
       o.total_amount
from customers c
inner join orders o
on c.customer_id = o.customer_id;

select r.restaurant_name,
       m.item_name,
       m.price
from restaurants r
inner join menu_items m
on r.restaurant_id = m.restaurant_id;

select c.customer_name,
       p.payment_method,
       p.payment_status,
       p.paid_amount
from customers c
inner join orders o
on c.customer_id = o.customer_id
inner join payments p
on o.order_id = p.order_id;

select c.customer_name,
       o.order_id,
       o.total_amount
from customers c
left join orders o
on c.customer_id = o.customer_id;

select dp.partner_name,
       dt.order_id,
       dt.pickup_time
from delivery_tracking dt
right join delivery_partners dp
on dt.partner_id = dp.partner_id;

select r1.restaurant_name as restaurant1,
       r2.restaurant_name as restaurant2,
       c.city_name
from restaurants r1
inner join restaurants r2
on r1.city_id = r2.city_id
and r1.restaurant_id < r2.restaurant_id
inner join cities c
on r1.city_id = c.city_id;

select c.city_name,
       count(r.restaurant_id) as total_restaurants
from restaurants r
inner join cities c
on r.city_id = c.city_id
group by c.city_name;

select c.customer_name,
       count(o.order_id) as total_orders
from customers c
inner join orders o
on c.customer_id = o.customer_id
group by c.customer_name;

select r.restaurant_name,
       sum(o.grand_total) as total_revenue
from restaurants r
inner join orders o
on r.restaurant_id = o.restaurant_id
group by r.restaurant_name;

select c.city_name,
       round(avg(r.rating),1) as average_rating
from restaurants r
inner join cities c
on r.city_id = c.city_id
group by c.city_name;

select c.city_name,
       count(r.restaurant_id) as total_restaurants
from restaurants r
inner join cities c
on r.city_id = c.city_id
group by c.city_name
having count(r.restaurant_id) > 5;

select c.customer_name,
       count(o.order_id) as total_orders
from customers c
inner join orders o
on c.customer_id = o.customer_id
group by c.customer_name
having count(o.order_id) > 10;

select c.customer_name,
       o.grand_total
from customers c
inner join orders o
on c.customer_id = o.customer_id
where o.grand_total = (
    select max(grand_total)
    from orders
);

select item_name,
       price
from menu_items
where price > (
    select avg(price)
    from menu_items
);

select order_id,
       grand_total,
       case
           when grand_total < 500 then 'Low'
           when grand_total between 500 and 1000 then 'Medium'
           else 'High'
       end as order_category
from orders;

select order_id,
       payment_status,
       ifnull(payment_status,'Pending') as status
from payments;

select customer_name,
       replace(email,'.com','.in') as modified_email
from customers;

select *
from orders
where year(order_date) = 2025;

select upper(customer_name) as customer_name,
       email
from customers;

select order_id,
       round(grand_total,2) as round_total,
       round(sqrt(grand_total),2) as square_root
from orders;