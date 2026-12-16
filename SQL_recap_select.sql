--Amaliy mashqlar
--1/10 — Oson
--customers jadvalidan faqat customer_id ustunini chiqar.

select c.customer_id 
from olist.customers c ; 

--2/10 — Oson
--orders jadvalidan barcha ustunlarni chiqar.

select *
from olist.orders o ;

--3/10 — Oson
--customers jadvalidan customer_city va customer_state ustunlarini chiqar.
select c.customer_city ,
	   c.customer_state 
from olist.customers c 

--4/10 — O‘rtacha
--orders jadvalidan order_id, customer_id, order_status ustunlarini chiqar.
select  o.order_id , 
		o.customer_id ,
		o.order_status 
from olist.orders o 

--5/10 — O‘rtacha
--products jadvalidan product_id, product_category_name ustunlarini chiqar.
select p.product_id ,
	   p.product_category_name 
from olist.products p 

--6/10 — O‘rtacha
--customers jadvalidan customer_city ustunini shahar deb nomlab chiqar.
select c.customer_city 
from olist.customers c 

--7/10 — Qiyin
--order_items jadvalidan order_id, product_id, price, freight_value ustunlarini chiqar.
select oi.order_id ,
	   oi.product_id ,
	   oi.price ,
	   oi.price 
from olist.order_items oi 

--8/10 — Qiyin
--sellers jadvalidan seller_id, seller_city, seller_state ustunlarini chiqar va ularning nomlarini o‘zgartir.
select s.seller_id as _id,
	   s.seller_city as city,
	   s.seller_state as state
from olist.sellers s 

--9/10 — Juda qiyin
--payments jadvalidan barcha ustunlarni chiqar, lekin order_id va payment_value ustunlari alohida tanlangan bo‘lsin.
select op.order_id ,
	   op.payment_value ,
	   *
from olist.order_payments op 

--10/10 — Professional
--orders jadvalidan order_id, customer_id, order_status, order_purchase_timestamp ustunlarini chiqar. Barcha ustunlarga tushunarli yangi nom ber.
select o.order_id as order_ID,
	   o.customer_id as customer_ID,
	   o.order_status as order_STATUS,
	   o.order_purchase_timestamp as order_time
from olist.orders o 
