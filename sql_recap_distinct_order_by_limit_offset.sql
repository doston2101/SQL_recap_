--DISTINCT

--5/10 — O‘rtacha
--2 ta topshiriq
--1-topshiriq.
--orders jadvalidan takrorlanmaydigan order_status va customer_id kombinatsiyalarini chiqar.
select distinct 
	o.order_id ,
	o.order_status 
from olist.orders o ;


--2-topshiriq.
--products jadvalidan takrorlanmaydigan product_category_name va product_weight_g kombinatsiyalarini chiqar.
select distinct 
	p.product_category_name ,
	p.product_weight_g 
from olist.products p 

--6/10 — O‘rtachadan qiyin
--3-topshiriq.
--customers jadvalidan nechta takrorlanmaydigan customer_city mavjudligini hisobla.
select count(distinct 
	c.customer_city )
from olist.customers c 

--4-topshiriq.
--order_payments jadvalidan nechta takrorlanmaydigan payment_type mavjudligini hisobla.
select
	count(distinct op.payment_type )
from olist.order_payments op ;

--7/10 — Qiyin
--5-topshiriq.
--customers jadvalidan har bir customer_state uchun bittadan customer_city va customer_id chiqar.

select
    count(distinct op.payment_type)
from olist.order_payments op;

--6-topshiriq.
--products jadvalidan har bir product_category_name uchun bittadan mahsulot chiqar. 
--Natijada quyidagi ustunlar bo‘lsin:
--- product_category_name
--- product_id
--- product_weight_g
--Har bir kategoriya ichida eng kichik product_weight_g qiymatiga ega mahsulot tanlansin.

select distinct on (p.product_category_name)
       p.product_category_name,
       p.product_id,
       p.product_weight_g
from olist.products as p
order by p.product_category_name, p.product_weight_g asc;

--------------limit_________offset-----------------------------------

--1-topshiriq — 5/10 orders table 
--Jadvaldan dastlabki 10 ta buyurtmani chiqar.
select o.customer_id ,
	   o.order_id ,
	   o.order_status 
from olist.orders o 
order by o.order_id 
limit 10 ;

--
--2-topshiriq — 6/10
--Dastlabki 20 ta qatorni tashlab ketib, keyingi 10 tasini chiqar.
select o.order_id ,
	   o.customer_id ,
	   o.order_purchase_timestamp 
from olist.orders o  
order by o.order_id 
limit 10 
offset 20 ;


--3-topshiriq — 7/10
--Eng qimmat 10 ta buyurtmani chiqar.
select oi.order_id ,
	   oi.product_id ,
	   oi.price 
from olist.order_items oi 
order by oi.price desc  
limit 10 ;

--4-topshiriq — 8/10
--Buyurtmalarni sanasi bo‘yicha tartiblab, ikkinchi sahifadagi 10 ta buyurtmani chiqar.
select o.order_id ,
	   o.customer_id ,
	   o.order_purchase_timestamp 
from olist.orders o 
order by o.order_purchase_timestamp desc   
limit 10 
offset 10 


--5-topshiriq — 9/10
--Eng arzon buyurtmalardan boshlab, 3-sahifadagi 15 ta buyurtmani chiqar.
select oi.order_id ,
	   oi.product_id ,
	   oi.price ,
	   oi.freight_value 
from olist.order_items oi 
order by oi.price asc   
limit 15 
offset 30 






