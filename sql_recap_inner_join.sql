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

--6-topshiriq. Mahsulot kategoriyalari tahlili
--Jadvallar:
--- olist.products
--- olist.order_items
--Vazifa:
--1. Mahsulotlarni sotuv ma'lumotlari bilan birlashtir.
--2. Har bir product_category_name bo‘yicha guruhla.
--3. Sotilgan mahsulotlar sonini hisobla.
--4. Umumiy sotuv summasini hisobla.
--5. Faqat umumiy sotuv summasi 10 000 dan yuqori kategoriyalarni chiqar.
--6. Natijani umumiy sotuv summasi bo‘yicha kamayish tartibida chiqar.

select p.product_category_name,
       count(oi.product_id),
       sum(oi.price)
from olist.products p
inner join olist.order_items oi
	on p.product_id = oi.product_id
group by p.product_category_name
having sum(oi.price) > 10000
order by sum(oi.price) desc



--7-topshiriq. Mijozlarning xarid statistikasi
--Jadvallar:
--- olist.customers
--- olist.orders
--- olist.order_items
--Vazifa:
--1. Uchta jadvalni birlashtir.
--2. Har bir customer_id bo‘yicha guruhla.
--3. Mijozning shahrini chiqar.
--4. Buyurtmalar sonini hisobla.
--5. Umumiy xarid summasini hisobla.
--6. Faqat umumiy xarid summasi 500 dan yuqori mijozlarni chiqar.
--7. Natijani xarid summasi bo‘yicha kamayish tartibida chiqar.

select c.customer_id,
       c.customer_city,
       count(distinct o.order_id),
       sum(oi.price)
from olist.customers c
inner join olist.orders o
	on c.customer_id = o.customer_id
inner join olist.order_items oi
	on o.order_id = oi.order_id
group by c.customer_id,
         c.customer_city
having sum(oi.price) > 500
order by sum(oi.price) DESC


--8-topshiriq. To‘lov turlari bo‘yicha tahlil
--Jadvallar:
--- olist.orders
--- olist.order_payments
--- olist.order_items
--Vazifa:
--1. Uchta jadvalni birlashtir.
--2. Har bir payment_type bo‘yicha guruhla.
--3. Buyurtmalar sonini hisobla.
--4. Umumiy to‘lov qiymatini hisobla.
--5. Umumiy mahsulot narxini hisobla.
--6. Faqat umumiy to‘lov qiymati 50 000 dan yuqori to‘lov turlarini chiqar.
--7. Natijani umumiy to‘lov qiymati bo‘yicha kamayish tartibida chiqar.

select p.payment_type,
       count(distinct o.order_id),
       sum(p.payment_value),
       sum(oi.price)
from olist.orders o
inner join olist.order_payments p
	on o.order_id = p.order_id
inner join olist.order_items oi
	on o.order_id = oi.order_id
group by p.payment_type
having sum(p.payment_value) > 50000
order by sum(p.payment_value) DESC



--9-topshiriq. Sotuvchilar rentabelligi
--Jadvallar:
--- olist.sellers
--- olist.order_items
--- olist.orders
--Vazifa:
--1. Uchta jadvalni birlashtir.
--2. Har bir seller_id bo‘yicha guruhla.
--3. Sotuvchi shahrini chiqar.
--4. Buyurtmalar sonini hisobla.
--5. Sotilgan mahsulotlar sonini hisobla.
--6. Umumiy mahsulot narxini hisobla.
--7. O‘rtacha mahsulot narxini hisobla.
--8. Faqat umumiy mahsulot narxi 5 000 dan yuqori sotuvchilarni chiqar.
--9. Natijani umumiy mahsulot narxi bo‘yicha kamayish tartibida chiqar.

select s.seller_id,
       s.seller_city,
       count(distinct o.order_id),
       count(oi.order_item_id),
       sum(oi.price),
       avg(oi.price)
from olist.sellers s
inner join olist.order_items oi
	on s.seller_id = oi.seller_id
inner join olist.orders o
	on oi.order_id = o.order_id
group by s.seller_id,
         s.seller_city
having sum(oi.price) > 5000
order by sum(oi.price) DESC


--10-topshiriq. Buyurtmalar va to‘lovlar tahlili
--Jadvallar:
--- olist.orders
--- olist.order_items
--- olist.order_payments
--- olist.customers
--Vazifa:
--1. To‘rtta jadvalni birlashtir.
--2. Har bir customer_state bo‘yicha guruhla.
--3. Buyurtmalar sonini hisobla.
--4. Mahsulotlarning umumiy narxini hisobla.
--5. Umumiy to‘lov qiymatini hisobla.
--6. O‘rtacha to‘lov qiymatini hisobla.
--7. Faqat umumiy to‘lov qiymati 100 000 dan yuqori hududlarni chiqar.
--8. Natijani umumiy to‘lov qiymati bo‘yicha kamayish tartibida chiqar.

select c.customer_state,
       count(distinct o.order_id),
       sum(oi.price),
       sum(p.payment_value),
       avg(p.payment_value)
from olist.orders o
inner join olist.customers c
	on o.customer_id = c.customer_id
inner join olist.order_items oi
	on o.order_id = oi.order_id
inner join olist.order_payments p
	on o.order_id = p.order_id
group by c.customer_state
having sum(p.payment_value) > 100000
order by sum(p.payment_value) desc




--11-topshiriq. Kategoriyalar va hududlar tahlili
--Jadvallar:
--- olist.products
--- olist.order_items
--- olist.sellers
--- olist.orders
--Vazifa:
--1. To‘rtta jadvalni birlashtir.
--2. product_category_name va seller_state bo‘yicha guruhla.
--3. Har bir kategoriya va hudud bo‘yicha sotilgan mahsulotlar sonini hisobla.
--4. Umumiy sotuv summasini hisobla.
--5. O‘rtacha mahsulot narxini hisobla.
--6. Faqat sotuv summasi 1 000 dan yuqori guruhlarni chiqar.
--7. Natijani sotuv summasi bo‘yicha kamayish tartibida chiqar.

select p.product_category_name,
       s.seller_state,
       count(oi.order_item_id),
       sum(oi.price),
       avg(oi.price)
from olist.products p
inner join olist.order_items oi
	on p.product_id = oi.product_id
inner join olist.sellers s
	on oi.seller_id = s.seller_id
inner join olist.orders o
	on oi.order_id = o.order_id
group by p.product_category_name,
         s.seller_state
having sum(oi.price) > 1000
order by sum(oi.price) desc


--6-topshiriq. Mahsulot kategoriyalari tahlili
--Jadvallar:
--- olist.products
--- olist.order_items
--Vazifa:
--1. Mahsulotlarni sotuv ma'lumotlari bilan birlashtir.
--2. Har bir product_category_name bo‘yicha guruhla.
--3. Sotilgan mahsulotlar sonini hisobla.
--4. Umumiy sotuv summasini hisobla.
--5. Faqat umumiy sotuv summasi 10 000 dan yuqori kategoriyalarni chiqar.
--6. Natijani umumiy sotuv summasi bo‘yicha kamayish tartibida chiqar.

select p.product_category_name,
       count(oi.product_id),
       sum(oi.price)
from olist.products p
inner join olist.order_items oi
	on p.product_id = oi.product_id
group by p.product_category_name
having sum(oi.price) > 10000
order by sum(oi.price) desc



--7-topshiriq. Mijozlarning xarid statistikasi
--Jadvallar:
--- olist.customers
--- olist.orders
--- olist.order_items
--Vazifa:
--1. Uchta jadvalni birlashtir.
--2. Har bir customer_id bo‘yicha guruhla.
--3. Mijozning shahrini chiqar.
--4. Buyurtmalar sonini hisobla.
--5. Umumiy xarid summasini hisobla.
--6. Faqat umumiy xarid summasi 500 dan yuqori mijozlarni chiqar.
--7. Natijani xarid summasi bo‘yicha kamayish tartibida chiqar.

select c.customer_id,
       c.customer_city,
       count(distinct o.order_id),
       sum(oi.price)
from olist.customers c
inner join olist.orders o
	on c.customer_id = o.customer_id
inner join olist.order_items oi
	on o.order_id = oi.order_id
group by c.customer_id,
         c.customer_city
having sum(oi.price) > 500
order by sum(oi.price) DESC


--8-topshiriq. To‘lov turlari bo‘yicha tahlil
--Jadvallar:
--- olist.orders
--- olist.order_payments
--- olist.order_items
--Vazifa:
--1. Uchta jadvalni birlashtir.
--2. Har bir payment_type bo‘yicha guruhla.
--3. Buyurtmalar sonini hisobla.
--4. Umumiy to‘lov qiymatini hisobla.
--5. Umumiy mahsulot narxini hisobla.
--6. Faqat umumiy to‘lov qiymati 50 000 dan yuqori to‘lov turlarini chiqar.
--7. Natijani umumiy to‘lov qiymati bo‘yicha kamayish tartibida chiqar.

select p.payment_type,
       count(distinct o.order_id),
       sum(p.payment_value),
       sum(oi.price)
from olist.orders o
inner join olist.order_payments p
	on o.order_id = p.order_id
inner join olist.order_items oi
	on o.order_id = oi.order_id
group by p.payment_type
having sum(p.payment_value) > 50000
order by sum(p.payment_value) DESC



--9-topshiriq. Sotuvchilar rentabelligi
--Jadvallar:
--- olist.sellers
--- olist.order_items
--- olist.orders
--Vazifa:
--1. Uchta jadvalni birlashtir.
--2. Har bir seller_id bo‘yicha guruhla.
--3. Sotuvchi shahrini chiqar.
--4. Buyurtmalar sonini hisobla.
--5. Sotilgan mahsulotlar sonini hisobla.
--6. Umumiy mahsulot narxini hisobla.
--7. O‘rtacha mahsulot narxini hisobla.
--8. Faqat umumiy mahsulot narxi 5 000 dan yuqori sotuvchilarni chiqar.
--9. Natijani umumiy mahsulot narxi bo‘yicha kamayish tartibida chiqar.

select s.seller_id,
       s.seller_city,
       count(distinct o.order_id),
       count(oi.order_item_id),
       sum(oi.price),
       avg(oi.price)
from olist.sellers s
inner join olist.order_items oi
	on s.seller_id = oi.seller_id
inner join olist.orders o
	on oi.order_id = o.order_id
group by s.seller_id,
         s.seller_city
having sum(oi.price) > 5000
order by sum(oi.price) DESC


--10-topshiriq. Buyurtmalar va to‘lovlar tahlili
--Jadvallar:
--- olist.orders
--- olist.order_items
--- olist.order_payments
--- olist.customers
--Vazifa:
--1. To‘rtta jadvalni birlashtir.
--2. Har bir customer_state bo‘yicha guruhla.
--3. Buyurtmalar sonini hisobla.
--4. Mahsulotlarning umumiy narxini hisobla.
--5. Umumiy to‘lov qiymatini hisobla.
--6. O‘rtacha to‘lov qiymatini hisobla.
--7. Faqat umumiy to‘lov qiymati 100 000 dan yuqori hududlarni chiqar.
--8. Natijani umumiy to‘lov qiymati bo‘yicha kamayish tartibida chiqar.

select c.customer_state,
       count(distinct o.order_id),
       sum(oi.price),
       sum(p.payment_value),
       avg(p.payment_value)
from olist.orders o
inner join olist.customers c
	on o.customer_id = c.customer_id
inner join olist.order_items oi
	on o.order_id = oi.order_id
inner join olist.order_payments p
	on o.order_id = p.order_id
group by c.customer_state
having sum(p.payment_value) > 100000
order by sum(p.payment_value) desc




--11-topshiriq. Kategoriyalar va hududlar tahlili
--Jadvallar:
--- olist.products
--- olist.order_items
--- olist.sellers
--- olist.orders
--Vazifa:
--1. To‘rtta jadvalni birlashtir.
--2. product_category_name va seller_state bo‘yicha guruhla.
--3. Har bir kategoriya va hudud bo‘yicha sotilgan mahsulotlar sonini hisobla.
--4. Umumiy sotuv summasini hisobla.
--5. O‘rtacha mahsulot narxini hisobla.
--6. Faqat sotuv summasi 1 000 dan yuqori guruhlarni chiqar.
--7. Natijani sotuv summasi bo‘yicha kamayish tartibida chiqar.

select p.product_category_name,
       s.seller_state,
       count(oi.order_item_id),
       sum(oi.price),
       avg(oi.price)
from olist.products p
inner join olist.order_items oi
	on p.product_id = oi.product_id
inner join olist.sellers s
	on oi.seller_id = s.seller_id
inner join olist.orders o
	on oi.order_id = o.order_id
group by p.product_category_name,
         s.seller_state
having sum(oi.price) > 1000
order by sum(oi.price) desc






