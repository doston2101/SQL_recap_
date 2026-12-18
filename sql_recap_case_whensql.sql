--1-topshiriq. Buyurtmalarni tasniflash
--Jadval: olist.orders
--- order_id, customer_id, order_status ustunlarini chiqar.
--- Faqat order_purchase_timestamp NULL bo‘lmagan buyurtmalarni ol.
--- CASE WHEN orqali statuslarni quyidagicha guruhla:
--  - delivered → Yetkazilgan
--  - shipped → Yo‘lda
--  - canceled → Bekor qilingan
--  - Boshqa statuslar → Boshqa.
--- Natijani yangi ustun sifatida chiqar.
--- Natijani status bo‘yicha alifbo tartibida sarala.

select o.order_id ,
	   o.customer_id ,
	   o.order_status,
	   case
        when o.order_status = 'delivered' THEN 'Yetkazilgan'
        when o.order_status = 'shipped' THEN 'Yolda'
        when o.order_status = 'canceled' THEN 'Bekor qilingan'
        else 'boshqa'
	   end as name_status
from olist.orders o
where o.order_purchase_timestamp is not null
order by o.order_status desc

--2 topshiriq. Mahsulot narxlarini tasniflash
--Jadval: olist.order_items
--- product_id va price ustunlarini chiqar.
--- Narxi 100 dan 1000 gacha bo‘lgan mahsulotlarni ol.
--- CASE WHEN orqali:
--  - 100–300 → Arzon
--  - 301–600 → O‘rtacha
--  - 601–1000 → Qimmat.
--- Narx bo‘yicha kamayish tartibida sarala.
--- Dastlabki 50 ta natijani chiqar.

select oi.product_id ,
	   oi.price,
	   case 
	   	when oi.price between 100 and 300 then 'Arzon'
	   	when oi.price > 301 and oi.price <= 600 then 'Urtacha'
	   	when oi.price > 600 and oi.price <= 1000 then 'Qimmat'
	   	else 'Boshqa'
	   end as price_category
from olist.order_items oi
where oi.price between 100 and 1000
order by oi.price desc
limit 50


-- 3 topshiriq. Mijozlarni tekshirish
--Jadval: olist.customers
--- customer_id, customer_city, customer_state ustunlarini chiqar.
--- customer_city NULL bo‘lmaganlarni ol.
--- Shahar nomi A harfi bilan boshlanadiganlarni top.
--- CASE WHEN yordamida customer_state qiymatiga qarab quyidagicha tasnifla:
--  - SP → Sao Paulo hududi
--  - RJ → Rio de Janeiro hududi
--  - Boshqa → Boshqa hudud.
--- Takrorlanmaydigan shaharlarni aniqlashni ham hisobga ol.

select c.customer_id ,
	   c.customer_city ,
	   c.customer_state,
	   case 
	   	when c.customer_state = 'SP' then 'Sao Paulo'
	   	when c.customer_state = 'RJ' then 'Rio de Janeiro'
	   	else 'boshqa hudud'
	   end as customer_state_category
from olist.customers c 
where c.customer_city is not null
	  and c.customer_state ilike 'a%'
	  
--4-topshiriq. Buyurtmalar statistikasi
--Jadval: olist.orders
--- Har bir order_status bo‘yicha buyurtmalar sonini hisobla.
--- CASE WHEN orqali:
--  - 100 000 dan ko‘p → Juda ko‘p
--  - 10 000 dan ko‘p → O‘rtacha
----  Qolganlari → Kam. 
--- Faqat buyurtmalar soni 1 000 dan ko‘p statuslarni chiqar.
--- Buyurtmalar soni bo‘yicha kamayish tartibida sarala.
select o.order_status ,
	   count(*) as count_nums,
	   case 
	   	when count(*) > 100000 then 'Juda kup'
	   	when count(*) > 1000 then 'Urtacha'
	   	else 'kam'
	   end category_count
from olist.orders o 
group by o.order_status 
having count(*) > 10000
order by count_nums desc


--5-topshiriq. Mahsulotlar narxi statistikasi
--Jadval: olist.order_items
--- Har bir product_id bo‘yicha:
--  - Mahsulotlar sonini;
--  - Umumiy narxni;
--  - O‘rtacha narxni;
--  - Eng yuqori narxni hisobla.
--- CASE WHEN yordamida o‘rtacha narxlarni tasnifla:
--  - 500 dan yuqori → Premium
--  - 100 dan yuqori → Standart
--  - Qolganlari → Ekonom.
--- Faqat mahsulotlar soni 5 tadan ko‘p bo‘lgan guruhlarni chiqar.

select oi.product_id ,
	   count(*) as count_nums,
	   sum(oi.price) as sum_nums,
	   avg(oi.price ) as avg_price,
	   max(oi.price ) as max_price,
	   case 
	   	when avg(oi.price) > 500 then 'Premium'
	   	when avg(oi.price) > 100 then 'Standart'
	   	else 'Ekonom'
	   end avg_category
from olist.order_items oi 
group by oi.product_id 
having count(*) > 5


--6-topshiriq. To‘lov turlari tahlili
--Jadval: olist.order_payments
--- Har bir payment_type bo‘yicha:
--  - To‘lovlar sonini;
--  - Umumiy to‘lov miqdorini;
--  - O‘rtacha to‘lov miqdorini hisobla.
--- CASE WHEN orqali to‘lov miqdorini tasnifla:
--  - 500 dan yuqori → Katta to‘lov
--  - 100 dan yuqori → O‘rtacha to‘lov
--  - Qolganlari → Kichik to‘lov.
--- Faqat 1000 dan ko‘p to‘lov yozuviga ega guruhlarni chiqar.

select op.payment_type ,
	  count(*) as count_nums,
	  sum(op.payment_value ) as sum_payment_value ,
	  avg(op.payment_value ) as avg_payment_value,
	  case 
	  	when avg(op.payment_value) > 500 then 'katta tulov'
	  	when avg(op.payment_value) > 100 then 'urtacha tulov'
	  	else 'kichik tulov'
	  end type_payment_value
from olist.order_payments op 
group by op.payment_type
having count(*) > 1000


--7-topshiriq. Buyurtmalarni murakkab filtrlash
--Jadval: olist.orders
--- order_id, customer_id, order_status, order_purchase_timestamp ustunlarini chiqar.
--- Faqat delivered, shipped, canceled statuslarini ol.
--- customer_id NULL bo‘lmasin.
--- CASE WHEN yordamida statuslarni ikki guruhga ajrat:
--  - delivered → Muvaffaqiyatli
--  - Boshqa statuslar → Muammo yoki jarayonda.
--- Natijani sana bo‘yicha kamayish tartibida sarala.
--- 100 ta natijani chiqar, dastlabki 20 tasini tashlab ket.

select o.order_status ,
	   o.order_id ,
	   o.customer_id ,
	   o.order_purchase_timestamp,
	   case 
	   	when o.order_status = 'delivered' then 'Muvaffaqiyatli'
	   	else 'Muammo yoki jarayonda'
	   end type_status
from olist.orders o 
where o.customer_id is not null 
	and o.order_status in ('delivered', 'shipped', 'canceled')
order by o.order_purchase_timestamp desc
limit 100
offset 20


--8-topshiriq. Sotuvlar tahlili
--Jadval: olist.order_items
--- Har bir seller_id bo‘yicha:
--  - Sotilgan mahsulotlar sonini;
--  - Umumiy tushumni;
--  - O‘rtacha mahsulot narxini hisobla.
--- CASE WHEN orqali sotuvchilarni tasnifla:
--  - Umumiy tushum 10 000 dan yuqori → Top seller
--  - 5 000 dan yuqori → O‘rtacha seller
--  - Qolganlari → Oddiy seller.
--- Faqat 10 tadan ko‘p mahsulot sotgan sellerlarni chiqar.
--- Tushum bo‘yicha kamayish tartibida sarala.

select oi.seller_id ,
	   count(*) as count_nums,
	   sum(oi.price) as sum_price,
	   avg(oi.price) as avg_price,
	   case 
	   	when sum(oi.price) > 10000 then 'top seller'
	   	when sum(oi.price) > 5000 then 'urtacha seller'
	   	else 'oddiy seller'
	   end type_price 
from olist.order_items oi 
group by oi.seller_id 
having count (*) > 10
order by sum(oi.price ) desc


--9-topshiriq. Geografik tahlil
--Jadval: olist.customers
--- Har bir customer_state bo‘yicha mijozlar sonini hisobla.
--- Turli shaharlar sonini hisobla.
--- CASE WHEN yordamida:
--  - Mijozlar soni 10 000 dan yuqori → Katta hudud
--  - 5 000 dan yuqori → O‘rta hudud
--  - Qolganlari → Kichik hudud.
--- Faqat mijozlar soni 1 000 dan yuqori hududlarni chiqar.
--- Natijani mijozlar soni bo‘yicha sarala.
--4-daraja: Professional analitik

select count(distinct c.customer_city) as count_city,
	   c.customer_state ,
	   count(*) as count_nums,
	   case 
	   	when count(*) >  10000 then 'katta hudud'
	   	when count(*) >  500 then 'urta hudud'
	   	else 'kichik hudud'
	   end type_city
from olist.customers c 
group by c.customer_state 
having count(*)> 1000
order by count_nums desc


--10-topshiriq. Buyurtmalarni status bo‘yicha chuqur tahlil qilish
--Jadval: olist.orders
--- Faqat sanasi mavjud buyurtmalarni ol.
--- Har bir status bo‘yicha buyurtmalar sonini hisobla.
--- Har bir status bo‘yicha turli mijozlar sonini hisobla.
--- CASE WHEN yordamida statuslarni:
--  - delivered → Yakunlangan
--  - canceled → Bekor qilingan
--  - Boshqa → Jarayonda.
--- Faqat buyurtmalar soni 10 000 dan ko‘p statuslarni chiqar.
--- Natijani buyurtmalar soni bo‘yicha kamayish tartibida sarala

select count(*) as count_nums,
	   count(distinct o.customer_id ) as  nums_customers,
	   case 
	   	when o.order_status = 'delivered' then 'Yakunlangan'
	   	when o.order_status = 'canceled' then 'Bekor qilingan'
	   	else 'Jarayonda'
	   end type_status
from olist.orders o 
where o.order_purchase_timestamp is not null
group by o.order_status 
having count(*) > 10000
order by count_nums desc





