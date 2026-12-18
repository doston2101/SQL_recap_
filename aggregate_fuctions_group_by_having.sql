--1-topshiriq
--olist.orders jadvalidan barcha buyurtmalar sonini aniqlagin.

select count(*)
from olist.orders o  

--2-topshiriq
--olist.order_items jadvalidan:
--- Mahsulotlarning umumiy sonini;
--- Umumiy narxni;
--- O‘rtacha narxni chiqar

select count(*),
		sum(oi.price ),
		avg(oi.price )
from olist.order_items oi  

--3-topshiriq
--olist.orders jadvalidan faqat delivered holatidagi buyurtmalar sonini aniqlagin.

select count(*) as status_delivered
from olist.orders o 
where o.order_status = 'delivered'

--4-topshiriq
--olist.order_items jadvalidan:
--- Eng arzon mahsulot narxi;
--- Eng qimmat mahsulot narxi;
--- O‘rtacha mahsulot narxini chiqar.

select 
	   min(oi.price),
	   max(oi.price),
	   avg(oi.price)
from olist.order_items oi  

--5-topshiriq
--olist.order_items jadvalidan freight_value bo‘yicha:
--- Umumiy yetkazib berish xarajatini;
--- O‘rtacha yetkazib berish xarajatini;
--- Eng yuqori yetkazib berish xarajatini aniqlagin.
select 
	   sum(oi.freight_value),
	   avg(oi.freight_value),
	   max(oi.freight_value)
from olist.order_items oi 

---------------group by -----------------------
--1-topshiriq. Buyurtmalar soni
--Jadval: olist.orders
--- Har bir order_status bo‘yicha buyurtmalar sonini aniqlagin.
--- Natijada order_status va total_orders ustunlari bo‘lsin.
--- Buyurtmalar sonini kamayish tartibida saralagin.
select count(*) as total_orders,
	   o.order_status 
from olist.orders o 
group by o.order_status 
order by total_orders desc


--2-topshiriq. Sotuvchilar soni
--Jadval: olist.order_items
--- Har bir seller_id bo‘yicha mahsulot qatorlari sonini aniqlagin.
--- Natijada seller_id va total_items bo‘lsin.
--- Eng ko‘p mahsulot sotgan sotuvchilar birinchi chiqsin.

select oi.seller_id ,
       count(*) as total_items
from olist.order_items oi 
group by oi.seller_id 
order by total_items desc

--3-topshiriq. Mahsulot narxlari tahlili
--Jadval: olist.order_items
--Har bir product_id bo‘yicha:
--- Jami sotilgan mahsulot qatorlari soni.
--- O‘rtacha narx.
--- Eng arzon narx.
--- Eng qimmat narx.
--Natijani product_id bo‘yicha chiqar.
select oi.product_id ,
	   count(*) as total_count,
	   avg(oi.price ) as avg_price,
	   min(oi.price ) as min_price,
	   max(oi.price ) as max_price
from olist.order_items oi 
group by oi.product_id 


--4-topshiriq. Yetkazib berish xarajatlari
--Jadval: olist.order_items
--Har bir seller_id bo‘yicha:
--- Jami freight_value.
--- O‘rtacha freight_value.
--- Eng yuqori freight_value.
--Jami yetkazib berish xarajati eng katta sotuvchi birinchi chiqsin.

select oi.seller_id,
	   sum(oi.freight_value) as sum_volue_freight,
	   avg(oi.freight_value ) as avg_volue_freight,
	   max(oi.freight_value ) as max_volue_freight
from olist.order_items oi 
group by oi.seller_id 
order by sum_volue_freight desc

--5-topshiriq. Mijozlar faolligi
--Jadval: olist.orders
--- Har bir customer_id bo‘yicha buyurtmalar sonini aniqlagin.
--- Birinchi buyurtma sanasini top.
--- Oxirgi buyurtma sanasini top.
--- Natijani buyurtmalar soni kamayish tartibida saralagin.

select o.customer_id ,
	   count(*) as total_orders,
	   min(o.order_purchase_timestamp ) as first_order_date,
	   max(o.order_purchase_timestamp ) as last_order_date
from olist.orders o 
group by o.customer_id 
order by total_orders desc


--6-topshiriq. Mahsulotlar savdo tahlili
--Jadval: olist.order_items
--Har bir product_id bo‘yicha:
--- Jami mahsulot qatorlari sonini aniqlagin.
--- Takrorlanmaydigan sotuvchilar sonini aniqlagin.
--- Jami savdo summasini hisobla.
--- O‘rtacha narxni hisobla.
--- Jami yetkazib berish xarajatini hisobla.
--Natijani jami savdo summasi bo‘yicha kamayish tartibida saralagin.

select oi.product_id ,
	   count(oi.product_id ) as number_,
	   count(distinct oi.seller_id ) as count_seller,
	   sum(oi.freight_value ) as sum_freight_value,
	   avg(oi.price) as avg_price,
	   sum(oi.price) AS total_price
from olist.order_items oi 
group by oi.product_id 
order by avg_price desc


--7-topshiriq. Bir nechta agregat tahlili
--Jadval: olist.order_items
--Har bir seller_id bo‘yicha:
--- Mahsulot qatorlari soni.
--- Takrorlanmaydigan mahsulotlar soni (DISTINCT product_id).
--- Jami savdo summasi.
--- O‘rtacha mahsulot narxi.
--- Jami freight xarajati.
select oi.seller_id,
	   count(*) as count_,
	   count(distinct oi.product_id ),
	   sum(oi.price),
	   avg(oi.price),
	   sum(oi.freight_value)
from olist.order_items oi 
group by oi.seller_id 
order by count_ desc


--8-topshiriq. Buyurtma statuslari va mijozlar
--Jadval: olist.orders
--Har bir order_status bo‘yicha:
--- Buyurtmalar soni.
--- Takrorlanmaydigan mijozlar soni (DISTINCT customer_id).
--- Eng eski buyurtma sanasi.
--- Eng yangi buyurtma sanasi.
--Sana ustuni: order_purchase_timestamp.

select o.order_status  ,
	   count(*) as total_orders,
	   count(distinct o.customer_id ) as count_customer,
	   min(o.order_purchase_timestamp ) as first_order_date,
	   max(o.order_purchase_timestamp ) as last_order_date
from olist.orders o 
group by o.order_status 
order by total_orders desc

----------------------having----------------------------
--1-topshiriq. Buyurtmalar statistikasi
--Jadval: olist.orders
--- Har bir order_status bo‘yicha buyurtmalar sonini hisobla.
--- Faqat buyurtmalar soni 10 000 dan ko‘p bo‘lgan statuslarni chiqar.
--- Natijani buyurtmalar soni bo‘yicha kamayish tartibida sarala.

select o.order_status ,
	   count(*) as count_order
from olist.orders o 
group by o.order_status 
having count(*) > 10000
order by count_order desc

--2-topshiriq. Sotuvchilar statistikasi
--Jadval: olist.order_items
--- Har bir seller_id bo‘yicha mahsulotlar sonini hisobla.
--- Faqat mahsulotlari 50 tadan ko‘p sotuvchilarni chiqar.
--- Natijani dastlabki 10 ta sotuvchi bilan chekla.

select oi.seller_id ,
	   count(*) as total_count
from olist.order_items oi 
group by oi.seller_id 
having count(*) > 50 
order by total_count desc  
limit 10 


--3-topshiriq. Yetkazilgan buyurtmalar
--Jadval: olist.orders
--- Faqat delivered statusidagi buyurtmalarni ol.
--- Har bir customer_id bo‘yicha buyurtmalar sonini hisobla.
--- Faqat 1 tadan ko‘p yoki teng buyurtma qilgan mijozlarni chiqar.
--- Natijani buyurtmalar soni bo‘yicha kamayish tartibida sarala.
select o.customer_id ,
	   count(*) as count_p
from olist.orders o 
where o.order_status = 'delivered'
group by o.customer_id 
having count(*) >= 1
order by count_p desc


--4-topshiriq. Mahsulotlar narxi
--Jadval: olist.order_items
--- Narxi 100 dan 500 gacha bo‘lgan mahsulotlarni ol.
--- Har bir product_id bo‘yicha mahsulotlar sonini va o‘rtacha narxini hisobla.
--- Faqat mahsulotlar soni 3 tadan ko‘p bo‘lgan guruhlarni chiqar.

select oi.product_id,
	   count(*) count_product,
	   avg(oi.price ) as avg_price
from olist.order_items oi 
where oi.price between 100 and 500 
group by oi.product_id 
having count (*) > 3
order by count_product desc


--5-topshiriq. Sotuvchilar tahlili
--Jadval: olist.order_items
--- Har bir seller_id bo‘yicha:
--  - Mahsulotlar qatorlari sonini;
--  - Turli mahsulotlar sonini;
--  - Turli buyurtmalar sonini;
--  - Umumiy savdo summasini hisobla.
--- Faqat 20 tadan ko‘p mahsulot qatori va 10 tadan ko‘p turli buyurtmasi bo‘lgan sotuvchilarni chiqar.
--- Umumiy savdo summasi bo‘yicha kamayish tartibida sarala.

select oi.seller_id ,
	   count(*) as count_num,
	   count(distinct oi.product_id) as coun_product,
	   count(distinct oi.order_id ),
	   sum(oi.price ) as sum_price
from olist.order_items oi 
group by oi.seller_id 
having count(*) > 20 
		and count(oi.order_id ) > 10 
order by sum_price desc


--6-topshiriq. Mijozlar faolligi
--Jadval: olist.orders
--- customer_id NULL bo‘lmagan buyurtmalarni ol.
--- Har bir mijoz bo‘yicha:
--  - Buyurtmalar sonini;
--  - Turli buyurtma statuslari sonini hisobla.
--- Faqat 2 tadan ko‘p buyurtma qilgan va kamida 2 xil statusga ega mijozlarni chiqar.
--- Natijani buyurtmalar soni bo‘yicha kamayish tartibida sarala

select o.customer_id ,
	   count(*) as count_nums,
	   count(distinct o.order_status ) as count_unic
from olist.orders o 
where o.customer_id is not null 
group by o.customer_id 
having count(*)> 2
		and count(distinct o.order_status ) >= 2 
order by count_nums desc

--7-topshiriq. Buyurtmalar statistikasi
--Jadval: olist.orders
--- order_purchase_timestamp NULL bo‘lmagan buyurtmalarni ol.
--- Har bir order_status bo‘yicha buyurtmalar sonini hisobla.
--- Har bir status bo‘yicha turli mijozlar sonini hisobla.
--- Faqat buyurtmalar soni 10 000 dan ko‘p va turli mijozlar soni 5 000 dan ko‘p bo‘lgan statuslarni chiqar.
--- Natijani buyurtmalar soni bo‘yicha kamayish tartibida sarala.

select o.order_status,
	   count(*) as count_status,
	   count(o.customer_id ) as count_customers
from olist.orders o 
where o.order_purchase_timestamp is not null
group by o.order_status 
having count(*) > 10000
		and count(o.customer_id ) > 5000
order by count_status desc

--8-topshiriq. Mahsulotlar narxi tahlili
--Jadval: olist.order_items
--- price NULL bo‘lmagan qatorlarni ol.
--- Har bir product_id bo‘yicha:
--  - Mahsulotlar qatorlari sonini;
--  - O‘rtacha narxni;
--  - Minimal narxni;
--  - Maksimal narxni hisobla.
--- Faqat mahsulotlar qatorlari 5 tadan ko‘p va o‘rtacha narxi 100 dan yuqori bo‘lgan guruhlarni chiqar.
--- O‘rtacha narx bo‘yicha kamayish tartibida sarala.

select oi.product_id ,
	   count (*) as count_nums,
	   avg(oi.price) as avg_pirce,
	   min(oi.price) as min_pirce,
	   max(oi.price) as max_pirce
from olist.order_items oi 
where oi.price is not null 
group by oi.product_id 
having count (*) > 5 
	   and avg(oi.price) > 100
order by avg_pirce desc

--9-topshiriq — Sotuvchilar statistikasi
--Jadval: olist.order_items
--Quyidagi shartlarni bajar:
--1. Faqat price qiymati 100 dan katta bo‘lgan mahsulotlarni ol.
--2. Har bir seller_id bo‘yicha guruhla.
--3. Quyidagilarni hisobla:
--   - Mahsulot qatorlari soni.
--   - Takrorlanmaydigan mahsulotlar soni.
--   - Takrorlanmaydigan buyurtmalar soni.
--   - Umumiy sotuv summasi (SUM(price)).
--   - O‘rtacha mahsulot narxi (AVG(price)).
--4. Faqat quyidagi shartlarga javob beradigan sotuvchilarni chiqar:
--   - Mahsulot qatorlari soni 30 dan ko‘p.
--   - Takrorlanmaydigan buyurtmalar soni 20 dan ko‘p.
--5. Umumiy sotuv summasi bo‘yicha kamayish tartibida sarala.
--6. Faqat dastlabki 15 ta natijani chiqar.
select oi.seller_id,
    count(*) as count_nums,
    count(distinct oi.product_id) as count_product_id,
    count(distinct oi.order_id) as count_order_id,
    sum(oi.price) as sum_price,
    avg(oi.price) as avg_price
from olist.order_items oi
where oi.price > 100
group by oi.seller_id
having count(*) > 30
	and count(distinct oi.order_id) > 20
order by sum_price desc
limit 1

--10-topshiriq — Mijozlar buyurtmalari tahlili
--Jadval: olist.orders
--Quyidagi shartlarni bajar:
--1. customer_id NULL bo‘lmagan buyurtmalarni ol.
--2. Har bir customer_id bo‘yicha guruhla.
--3. Quyidagilarni hisobla:
--   - Jami buyurtmalar soni.
--   - Takrorlanmaydigan buyurtma statuslari soni.
--   - Birinchi buyurtma sanasi (MIN(order_purchase_timestamp)).
--   - Oxirgi buyurtma sanasi (MAX(order_purchase_timestamp)).
--4. Faqat quyidagi shartlarga javob beradigan mijozlarni chiqar:
--   - Buyurtmalar soni kamida 3 ta.
--   - Turli statuslar soni kamida 2 ta.
--5. Buyurtmalar soni bo‘yicha kamayish tartibida sarala.
--6. Faqat dastlabki 20 ta natijani chiqar.
select o.customer_id,
    count(*) as sum_count_nums,
    count(distinct o.order_status) as count_order_status,
    min(o.order_purchase_timestamp) as first_purchase_timestamp,
    max(o.order_purchase_timestamp) as last_purchase_timestamp
from olist.orders o
where o.customer_id is not null
group by o.customer_id
having count(*) >= 3
and count(distinct o.order_status) >= 2
order by sum_count_nums desc
limit 20




