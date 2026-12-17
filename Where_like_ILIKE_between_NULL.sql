--5/10
-- Boshlang‘ich aralash shartlar
--1-topshiriq. Buyurtmalarni saralash
--Jadval: olist.orders
--Quyidagi shartlarni bajar:
--- Faqat delivered va shipped holatidagi buyurtmalarni chiqar.
--- Natijada order_id, customer_id, order_status ustunlari bo‘lsin.
--- Buyurtmalarni order_purchase_timestamp bo‘yicha kamayish tartibida sarala.
--- Faqat dastlabki 20 ta qatorni chiqar.

select o.order_id ,
	   o.customer_id ,
	   o.order_status ,
	   o.order_purchase_timestamp 
from olist.orders o 
where o.order_status  in ('delivered' , 'shipped')
order by o.order_purchase_timestamp desc 
limit 20 

--2-topshiriq. Mahsulot narxlari
--Jadval: olist.order_items
--- Narxi 100 dan 500 gacha bo‘lgan mahsulotlarni top.
--- Faqat order_id, product_id, price, freight_value ustunlarini chiqar.
--- Narx bo‘yicha o‘sish tartibida sarala.
--- Birinchi 10 ta qatorni chiqar.

select oi.order_id ,
	   oi.product_id ,
	   oi.price ,
	   oi.freight_value 
from olist.order_items oi 
where oi.price between 100 and 500
order by oi.price 
limit 10

--6/10
-- Bir nechta operatorlar
--3-topshiriq. Buyurtmalar holati
--Jadval: olist.orders
--- delivered, shipped, canceled holatidagi buyurtmalarni tanla.
--- customer_id NULL bo‘lmasin.
--- order_purchase_timestamp bo‘yicha eng yangi buyurtmalar birinchi chiqsin.
--- 15 ta qator chiqar.

select o.customer_id ,
	   o.order_id,
	   o.order_status ,
	   o.order_purchase_timestamp 
from olist.orders o 
where o.customer_id is not null 
	  and o.order_status in ('delivered', 'shipped', 'canceled' )
order by o.order_purchase_timestamp 
limit 15

--4-topshiriq. Mahsulot kategoriyalari
--Jadval: olist.products
--- product_category_name ichida beleza yoki cama so‘zlari qatnashgan kategoriyalarni top.
--- product_category_name NULL bo‘lmasin.
--- Faqat product_id va product_category_name ustunlarini chiqar.
--- Natijalarni kategoriya nomi bo‘yicha sarala

select p.product_id ,
	   p.product_category_name 
from olist.products p 
where p.product_category_name is not null 
	and (p.product_category_name ilike '%beleza%'
	or p.product_category_name ilike '%cama%') 
order by p.product_category_name desc
	
--7/10
-- Murakkabroq filtrlash
--5-topshiriq. Buyurtmalarni sana bo‘yicha tahlil qilish
--Jadval: olist.orders
--- 2017-yil davomida yaratilgan buyurtmalarni top.
--- Buyurtma holati canceled bo‘lmasin.
--- order_delivered_customer_date NULL bo‘lmagan buyurtmalarni chiqar.
--- Natijada order_id, order_status, order_purchase_timestamp, order_delivered_customer_date ustunlari bo‘lsin.
--- Eng eski buyurtmalar birinchi chiqsin.

select 
    o.order_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date
from olist.orders o 
where o.order_delivered_customer_date >= '2017-01-01' 
	and o.order_purchase_timestamp < '2017-12-31'
	and o.order_status != 'canceled'
	and o.order_delivered_customer_date is not null 
order by o.order_purchase_timestamp asc	

--6-topshiriq. Qimmat mahsulotlar
--Jadval: olist.order_items
--- Narxi 200 dan 1000 gacha bo‘lgan mahsulotlarni top.
--- freight_value 50 dan katta bo‘lsin.
--- product_id NULL bo‘lmasin.
--- Narxi bo‘yicha kamayish tartibida sarala.
--- Dastlabki 20 ta natijani chiqar.

select *
from olist.order_items oi 
where oi.price between 200 and 1000
	and oi.freight_value > 50 
	and oi.product_id is not null 
order by oi.price desc 
limit 20 


--8/10
-- Mantiqiy shartlar
--7-topshiriq. Buyurtmalarni holati bo‘yicha ajratish
--Jadval: olist.orders
--Quyidagi shartlardan foydalan:
--- Buyurtma holati delivered yoki shipped bo‘lsin.
--- Yoki buyurtma holati canceled bo‘lib, customer_id NULL bo‘lmasin.
--- order_id va customer_id NULL bo‘lmasin.
--- Natijalarni sana bo‘yicha kamayish tartibida chiqar.

select *
from olist.orders o 
where (
	o.order_status in ('delivered','shipped')
	or (o.order_status  = 'canceled' and o.customer_id is not null)
	  )
	and o.customer_id is not null 
	and o.order_id is not null
order by o.order_purchase_timestamp desc


--8-topshiriq. Mahsulotlarni kategoriya bo‘yicha qidirish
--Jadval: olist.products
--- Kategoriya nomi a harfi bilan boshlansin.
--- Yoki kategoriya nomi ichida beleza so‘zi qatnashsin.
--- product_category_name NULL bo‘lmasin.
--- product_id va product_category_name ustunlarini chiqar.
--- Natijadan dastlabki 30 ta qatorni chiqar.

select p.product_id ,
	   p.product_category_name 
from olist.products p 
where (p.product_category_name ilike 'a%'
	or p.product_category_name ilike '%beleza%'
	   )
	and p.product_category_name is not null 
limit 30
	     
--9/10
-- Professional darajadagi filtrlash
--9-topshiriq. Yetkazib berish holatini tekshirish
--Jadval: olist.orders
--- Buyurtma holati delivered bo‘lsin.
--- Buyurtma sanasi 2017-yil 1-yanvardan 2018-yil 1-yanvargacha bo‘lsin.
--- Yetkazib berilgan sana NULL bo‘lmasin.
--- Buyurtma mijozga va'da qilingan sanadan oldin yoki aynan o‘sha kuni yetkazilgan bo‘lsin.
--- Quyidagi ustunlarni chiqar: order_id, order_status, order_purchase_timestamp, order_delivered_customer_date, order_estimated_delivery_date.
--- Yetkazib berilgan sanasi bo‘yicha kamayish tartibida sarala.

select o.order_id ,
	   o.order_status ,
	   o.order_purchase_timestamp ,
	   o.order_delivered_customer_date ,
	   o.order_estimated_delivery_date 
from olist.orders o  
where o.order_status = 'delivered'
      and o.order_purchase_timestamp >= '2017-01-01' 
      and o.order_purchase_timestamp < '2018-01-01'
      and o.order_delivered_customer_date is not null
	  and o.order_estimated_delivery_date is not null
      and o.order_delivered_customer_date <= o.order_estimated_delivery_date 
order by o.order_delivered_customer_date desc 

--10-topshiriq. Mahsulotlar va narxlar
--Jadval: olist.order_items
--- Narxi 100 dan 500 gacha bo‘lgan mahsulotlarni top.
--- Yoki narxi 1000 dan katta va freight_value 100 dan kichik bo‘lgan mahsulotlarni top.
--- product_id NULL bo‘lmasin.
--- order_id, product_id, price, freight_value ustunlarini chiqar.
--- Narxi bo‘yicha kamayish tartibida sarala.
--- 10 ta qatorni tashlab ketib, keyingi 20 tasini chiqar.

select oi.order_id ,
	   oi.product_id ,
	   oi.price ,
	   oi.freight_value 
from olist.order_items oi 
where (oi.price between 100 and 500
	or (oi.price > 1000 and oi.freight_value < 100)
	   )
	and oi.product_id  is not null 
order by oi.price desc
offset 10 
limit 20