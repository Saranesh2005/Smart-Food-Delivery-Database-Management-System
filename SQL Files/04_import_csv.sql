LOAD DATA LOCAL INFILE 'C:/Users/saran/Desktop/food_sql/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_name,email,phone,gender,dob,address,city_id,created_at);

LOAD DATA LOCAL INFILE 'C:/Users/saran/Desktop/food_sql/restaurants.csv'
INTO TABLE restaurants
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(restaurant_name,owner_name,phone,address,city_id,rating,opening_time,closing_time);

LOAD DATA LOCAL INFILE 'C:/Users/saran/Desktop/food_sql/delivery_partners.csv'
INTO TABLE delivery_partners
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(partner_name,phone,vehicle_type,joining_date,rating,city_id);

LOAD DATA LOCAL INFILE 'C:/Users/saran/Desktop/food_sql/menu_items.csv'
INTO TABLE menu_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(menu_name,category_id,restaurant_id,price,availability);

LOAD DATA LOCAL INFILE 'C:/Users/saran/Desktop/food_sql/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id,restaurant_id,partner_id,status_id,coupon_id,order_date,total_amount,delivery_fee,tax_amount,discount_amount,grand_total);

LOAD DATA LOCAL INFILE 'C:/Users/saran/Desktop/food_sql/order_items.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id,menu_id,quantity,unit_price,subtotal);

LOAD DATA LOCAL INFILE 'C:/Users/saran/Desktop/food_sql/payments.csv'
INTO TABLE payments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id,payment_method,payment_status,paid_amount,payment_date);

LOAD DATA LOCAL INFILE 'C:/Users/saran/Desktop/food_sql/delivery_tracking.csv'
INTO TABLE delivery_tracking
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id,partner_id,pickup_time,expected_delivery_time,actual_delivery_time,distance_km,traffic_level,weather,delay_minutes);

LOAD DATA LOCAL INFILE 'C:/Users/saran/Desktop/food_sql/reviews.csv'
INTO TABLE reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id,customer_id,restaurant_rating,delivery_rating,review_text);