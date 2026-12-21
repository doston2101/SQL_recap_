--1-topshiriq. Buyurtmalar va mijozlar
--Jadvallar:
--- olist.orders
--- olist.customers
--Talablar:
--- order_id, customer_id, order_status ustunlarini chiqar.
--- customer_city ustunini ham chiqar.
--- Faqat mos kelgan yozuvlarni chiqar.

select c.customer_id,
       c.customer_city,
       o.order_id,
       o.order_status
from olist.customers c
inner join olist.orders o
      on c.customer_id = o.customer_id


--2-topshiriq. Buyurtmalar va to‘lovlar
--Jadvallar:
--- olist.orders
--- olist.order_payments
--Vazifa:
--1. Buyurtmalarni to‘lovlari bilan birlashtir.
--2. order_id, order_status, payment_type, payment_value ustunlarini chiqar.
--3. Faqat credit_card orqali to‘langan buyurtmalarni chiqar.
--4. payment_value 100 dan yuqori bo‘lsin.
--5. Natijani to‘lov qiymati bo‘yicha kamayish tartibida chiqar.

select o.order_id,
       o.order_status,
       p.payment_type,
       p.payment_value
from olist.orders o
inner join olist.order_payments p
      on o.order_id = p.order_id
where p.payment_type = 'credit_card'
    and p.payment_value > 100
order by p.payment_value DESC

--3-topshiriq. Buyurtmalar va mahsulotlar
--Jadvallar:
--- olist.orders
--- olist.order_items
--- olist.products
--Vazifa:
--1. Uchta jadvalni birlashtir.
--2. order_id, product_id, product_category_name, price ustunlarini chiqar.
--3. Faqat narxi 100 dan yuqori mahsulotlarni chiqar.
--4. Natijani price bo‘yicha kamayish tartibida chiqar.

select o.order_id,
       oi.product_id,
       p.product_category_name,
       oi.price
from olist.orders o
inner join olist.order_items oi
	on o.order_id = oi.order_id
inner join olist.products p
	on oi.product_id = p.product_id
where oi.price > 100
order by oi.price DESC



--4-topshiriq. Sotuvchilar va buyurtmalar
--Jadvallar:
--- olist.sellers
--- olist.order_items
--- olist.orders
--Vazifa:
--1. Sotuvchilarni buyurtmalari bilan birlashtir.
--2. seller_id, seller_city, order_id, price, freight_value ustunlarini chiqar.
--3. Faqat price 200 dan yuqori bo‘lgan mahsulotlarni chiqar.
--4. Natijani seller_city bo‘yicha tartibla.

select s.seller_id,
       s.seller_city,
       o.order_id,
       oi.price,
       oi.freight_value
from olist.sellers s
inner join olist.order_items oi
	on s.seller_id = oi.seller_id
inner join olist.orders o
	on oi.order_id = o.order_id
where oi.price > 200
order by s.seller_city


--5-topshiriq. Hududlar bo‘yicha sotuvchilar statistikasi
--Jadvallar:
--- olist.sellers
--- olist.order_items
--Vazifa:
--1. Ikkala jadvalni birlashtir.
--2. Har bir seller_state bo‘yicha guruhla.
--3. Sotuvchilar sonini hisobla.
--4. Sotilgan mahsulotlar sonini hisobla.
--5. Faqat mahsulotlar soni 100 dan yuqori hududlarni chiqar.
--6. Natijani mahsulotlar soni bo‘yicha kamayish tartibida chiqar.

select s.seller_state,
       count(distinct s.seller_id),
       count(oi.order_item_id)
from olist.sellers s
inner join olist.order_items oi
	on s.seller_id = oi.seller_id
group by s.seller_state
having count(oi.order_item_id) > 100
order by count(oi.order_item_id) desc








