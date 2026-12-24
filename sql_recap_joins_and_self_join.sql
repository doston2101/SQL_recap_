
--
--1-topshiriq. Buyurtmalar va mijozlar
--
--Jadvallar:
--- olist_orders_dataset
--- olist_customers_dataset
--Vazifa:
--- Barcha buyurtmalarni chiqar.
--- order_id, customer_id, customer_city ustunlarini ko‘rsat.
--- Mijoz jadvalida mos yozuv topilmasa ham buyurtma natijada qolishi kerak.

select o.order_id ,
	   c.customer_id ,
	   c.customer_city 
from olist.orders o 
left join olist.customers c 
	on o.customer_id = c.customer_id 



--2-topshiriq. Buyurtma bermagan mijozlar
--
--Jadvallar:
--- olist_customers_dataset
--- olist_orders_dataset
--Vazifa:
--- Barcha mijozlarni chiqar.
--- Har bir mijozning buyurtma raqamini ko‘rsat.
--- Hech qanday buyurtma bermagan mijozlar ham natijada qolishi kerak.

select c.customer_id ,
	   o.order_id ,
	   o.order_status ,
	   c.customer_unique_id 
from olist.customers c 
left join olist.orders o 
	on c.customer_id = o.customer_id 
	
	
	
--3-topshiriq. To‘liq mijoz va buyurtma ma’lumotlari
--
--Jadvallar:
--- olist_customers_dataset
--- olist_orders_dataset
--Vazifa:
--- Mijozlar va buyurtmalar haqidagi barcha yozuvlarni chiqar.
--- Mos keladigan ma’lumotlarni bog‘la.
--- Mos kelmaydigan yozuvlar ham natijada qolishi kerak.

select * 
from olist.customers c 
full outer join olist.orders o 
	on c.customer_id = o.customer_id 
	
	
	--4-topshiriq. Mahsulotlar va sotuvchilar kombinatsiyasi
--
--Jadvallar:
--- olist_products_dataset
--- olist_sellers_dataset
--Vazifa:
--- Har bir mahsulotni har bir sotuvchi bilan kombinatsiya qil.
--- product_id, product_category_name, seller_id, seller_city ustunlarini chiqar.

select *
from olist.products p 
cross join olist.sellers s 
	


--5-topshiriq. Bir shahardagi mijozlar
--
--Jadval:
--
--- olist_customers_dataset
--
--Vazifa:
--- Bir xil shaharda yashaydigan mijozlarni juftlik qilib chiqar.
--- customer_id va customer_city ustunlarini ko‘rsat.
--- Mijoz o‘zi bilan juftlik hosil qilmasin.

select c.customer_id ,
	   c.customer_city ,
	   cc.customer_id  as customer_comb
from olist.customers c
join olist.customers cc 
	on c.customer_city = cc.customer_city 
	and c.customer_id = cc.customer_id 


--6-topshiriq. Yetkazib berilgan buyurtmalar
--
--Jadvallar:
--- olist_orders_dataset
--- olist_customers_dataset
--Vazifa:
--- Barcha buyurtmalarni chiqar.
--- Faqat delivered statusidagi buyurtmalarni mijoz ma’lumotlari bilan ko‘rsat.
--- Mijoz ma’lumoti topilmagan buyurtmalar ham natijada qolishi kerak.

select *
from olist.orders o 
left join olist.customers c 
	on o.customer_id = c.customer_id 
where o.order_status  = 'delivered'


--7-topshiriq. Yetkazib berilgan buyurtmasi bo‘lmagan mijozlar
--
--Jadvallar:
--- olist_customers_dataset
--- olist_orders_dataset
--Vazifa:
--- Barcha mijozlarni chiqar.
--- Har bir mijozning faqat delivered statusidagi buyurtmalarini ko‘rsat.
--- Bunday buyurtmasi bo‘lmagan mijozlar ham natijada qolishi kerak.

select *
from olist.customers c 
left join olist.orders o 
	on c.customer_id = o.customer_id 
where o.order_status = 'delivered'


--8-topshiriq. Mahsulotlar va buyurtma tarkibi
--
--Jadvallar:
--- olist_products_dataset
--- olist_order_items_dataset
--Vazifa:
--- Mahsulotlar va buyurtma tarkibidagi yozuvlarni chiqar.
--- product_id, product_category_name, order_id, price ustunlarini ko‘rsat.
--- Sotilmagan mahsulotlar va mahsulot jadvalida mavjud bo‘lmagan product_id qiymatlari ham natijada qolishi kerak.

select p.product_id ,
	   p.product_category_name ,
	   oi.order_id ,
	   oi.price 
from olist.products p 
full outer join olist.order_items oi 
	on p.product_id = oi.product_id 

--9-topshiriq. Mahsulotlar va to‘lov turlari
--
--Jadvallar:
--- olist_products_dataset
--- olist_order_payments_dataset
--Vazifa:
--- Har bir mahsulotni to‘lov jadvalidagi har bir to‘lov yozuvi bilan kombinatsiya qil.
--- product_id, product_category_name, payment_type, payment_value ustunlarini chiqar.
--- Natijadagi yozuvlar soni nima sababdan ko‘payishini tushuntir.

select p.product_id ,
	   p.product_category_name ,
	   op.payment_type ,
	   op.payment_value 
from olist.products p 
cross join olist.order_payments op 
	
--10-topshiriq. Bir shahardagi sotuvchilar
--
--Jadval:
--
--- olist_sellers_dataset
--
--Vazifa:
--- Bir xil shaharda joylashgan sotuvchilarni juftlik qilib chiqar.
--- seller_id, seller_city ustunlarini ko‘rsat.
--- Sotuvchi o‘zi bilan juftlik hosil qilmasin.

select * 
from olist.sellers s 
join olist.sellers s2 
	on s.seller_id = s2.seller_id 
	and s.seller_city < s2.seller_city 


--11-topshiriq. Sotuvchilar savdosi
--
--Jadvallar:
--- olist_sellers_dataset
--- olist_order_items_dataset
--Vazifa:
--- Har bir sotuvchi bo‘yicha:
--  - Sotilgan mahsulot qatorlari sonini hisobla.
--  - Umumiy savdo summasini hisobla.
--- Hech qanday mahsulot sotmagan sotuvchilar ham natijada qolishi kerak.

select s.seller_id ,
	   count(oi.order_id ) as count_product,
	   coalesce(sum(oi.price ), 0) as sum_price
from olist.sellers s 
left join olist.order_items oi 
	on s.seller_id = oi.seller_id 
group by s.seller_id 

	
--12-topshiriq. Mijozlar buyurtmalari statistikasi
--
--Jadvallar:
--- olist_customers_dataset
--- olist_orders_dataset
--Vazifa:
--- Har bir mijoz bo‘yicha buyurtmalar sonini hisobla.
--- Buyurtma bermagan mijozlar ham natijada qolishi kerak.
--- customer_id, customer_city, buyurtmalar sonini chiqar.

select c.customer_id ,
	c.customer_city ,
	count(o.order_id ) as count_nums
from olist.customers c 
left join olist.orders o 
	on c.customer_id = o.customer_id 
group by c.customer_id , c.customer_city  


--13-topshiriq. Mahsulotlar savdosi
--
--Jadvallar:
--- olist_products_dataset
--- olist_order_items_dataset
--Vazifa:
--- Har bir mahsulot bo‘yicha:
--  - Buyurtma tarkibida necha marta qatnashganini hisobla.
--  - Umumiy sotuv summasini hisobla.
--- Hech qachon sotilmagan mahsulotlar ham natijada qolishi kerak.
select coalesce(p.product_id, oi.product_id ) as product_id,
	   count(oi.order_id ) as count_product,
	   coalesce(sum(oi.price ), 0) as sum_price 
from olist.products p 
full outer join olist.order_items oi 
	on p.product_id = oi.product_id 
group by coalesce(p.product_id, oi.product_id ) 


--14-topshiriq. Sotuvchilar hududi va to‘lov turlari
--
--Jadvallar:
--- olist_sellers_dataset
--- olist_order_payments_dataset
--Vazifa:
--- Sotuvchilar joylashgan hududlar va to‘lov turlari kombinatsiyalarini chiqar.
--- seller_state va payment_type ustunlarini ko‘rsat.
--- Har bir hudud va to‘lov turi kombinatsiyasi natijada faqat bir marta ko‘rinsin.


select s.seller_state ,
	   op.payment_type 
from olist.sellers s 
cross join olist.order_payments op 


--15-topshiriq. Bir shahardagi mijozlar soni
--
--Jadval:
--
--- olist_customers_dataset
--
--Vazifa:
--- Bir xil shaharda yashaydigan mijozlar juftliklarini aniqlagin.
--- Har bir shahar bo‘yicha juftliklar sonini hisobla.
--- Mijoz o‘zi bilan juftlik hosil qilmasin.

select c.customer_id ,
	   count(*) as count_nums
from olist.customers c 
join olist.customers c2
	on c.customer_city = c2.customer_city 
	and c.customer_id < c2.customer_id 
group by c.customer_id 


--16-topshiriq. To‘lovlar va mijozlar
--
--Jadvallar:
--- olist_order_payments_dataset
--- olist_orders_dataset
--- olist_customers_dataset
--Vazifa:
--- Barcha to‘lov yozuvlarini chiqar.
--- order_id, customer_id, customer_city, payment_type, payment_value ustunlarini ko‘rsat.
--- Mijoz ma’lumoti mavjud bo‘lmagan to‘lov yozuvlari ham natijada qolishi kerak.

select op.order_id ,
       c.customer_id ,
       c.customer_city ,
       op.payment_type ,
       OP.payment_value 
from olist.order_payments op 
left join olist.orders o 
	on op.order_id = o.order_id 
left join olist.customers c 
	on o.customer_id = c.customer_id 


--17-topshiriq. Sotuvchilar va mahsulotlar
--
--Jadvallar:
--- olist_sellers_dataset
--- olist_order_items_dataset
--- olist_products_dataset
--Vazifa:
--- Barcha sotuvchilarni chiqar.
--- Sotuvchilar sotgan mahsulotlarning kategoriyasini ko‘rsat.
--- Har bir sotuvchi bo‘yicha mahsulot qatorlari sonini hisobla.
--- Hech narsa sotmagan sotuvchilar ham natijada qolishi kerak.
	
select s.seller_id,
		p.product_category_name,
		COUNT(oi.order_id) as count_nums
from olist.sellers s 
left join olist.order_items oi 
	on s.seller_id  = oi.seller_id 
left join olist.products p 
	on oi.product_id  = p.product_id 
group by s.seller_id , p.product_category_name 



--18-topshiriq. Mijozlar, buyurtmalar va to‘lovlar
--
--Jadvallar:
--- olist_customers_dataset
--- olist_orders_dataset
--- olist_order_payments_dataset
--Vazifa:
--- Mijozlar, buyurtmalar va to‘lovlar haqidagi barcha yozuvlarni chiqar.
--- Mos keladigan ma’lumotlarni bog‘la.
--- Uchala jadvalda ham mos kelmaydigan yozuvlar yo‘qolmasin.

select c.customer_id,
    o.order_id,
    op.payment_type,
    op.payment_value
from olist.customers c 
full outer join olist.orders o 
	on c.customer_id = o.customer_id 
full outer join olist.order_payments op 
	on o.order_id = op.order_id 


--19-topshiriq. Uchta jadval kombinatsiyasi
--
--Jadvallar:
--- olist_sellers_dataset
--- olist_products_dataset
--- olist_order_payments_dataset
--Vazifa:
--- Sotuvchilar hududlari, mahsulot kategoriyalari va to‘lov turlarining barcha kombinatsiyalarini chiqar.
--- seller_state, product_category_name, payment_type ustunlarini ko‘rsat.
--- Har bir kombinatsiya faqat bir marta chiqsin.

select s.seller_state ,
	   p.product_category_name ,
	   op.payment_type 
from olist.sellers s 
cross join olist.products p 
cross join olist.order_payments op

	
--20-topshiriq. Bir kategoriyadagi mahsulotlar
--
--Jadval:
--
--- olist_products_dataset
--
--Vazifa:
--- Bir xil kategoriyaga tegishli mahsulotlarni juftlik qilib chiqar.
--- product_id va product_category_name ustunlarini ko‘rsat.
--- Mahsulot o‘zi bilan juftlik hosil qilmasin.
--- NULL kategoriyalarni hisobga olma.

select p.product_id,
    p.product_category_name,
    p2.product_id as p2,
    p2.product_category_name as p2
from olist.products p 
join olist.products p2 
 	on p.product_category_name = p2.product_category_name 
 	and p.product_id < p2.product_id 
where p.product_category_name is not null

--21-topshiriq. Sotuvchilar va buyurtmalar tahlili
--
--Jadvallar:
--- olist_sellers_dataset
--- olist_order_items_dataset
--- olist_orders_dataset
--Vazifa:
--- Har bir sotuvchi bo‘yicha:
--  - Buyurtmalar sonini hisobla.
--  - Umumiy savdo summasini hisobla.
--  - Buyurtmalar statuslarini ko‘rsat.
--- Hech qanday buyurtma tarkibida qatnashmagan sotuvchilar ham natijada qolishi kerak.

select s.seller_id ,
	   count(distinct o.order_id ) as cunt_orders,
	   coalesce(sum(oi.price ), 0 ) as sum_price,
	   string_agg(o.order_status , ',') as status
from olist.sellers s 
left join olist.order_items oi 
	on s.seller_id = oi.seller_id 
left join olist.orders o 
	on oi.order_id = o.order_id 
group by s.seller_id 



--22-topshiriq. Mijozlarning moliyaviy statistikasi
--
--Jadvallar:
--- olist_customers_dataset
--- olist_orders_dataset
--- olist_order_payments_dataset
--Vazifa:
--- Har bir mijoz bo‘yicha:
--  - Buyurtmalar sonini hisobla.
--  - To‘lovlarning umumiy summasini hisobla.
--  - Turli to‘lov turlari sonini hisobla.
--- Buyurtmasi yoki to‘lovi bo‘lmagan mijozlar ham natijada qolishi kerak.
--- Buyurtmalar soni va to‘lov summasi noto‘g‘ri ko‘payib ketmasligiga e’tibor ber.

select count(distinct o.order_id ) as cunt_orders,
	  coalesce(sum(op.payment_value ), 0) as sum_payment_sum_type,
	  count(distinct op.payment_type ) as payment_type
from olist.customers c 
left join olist.orders o 
	on c.customer_id = o.customer_id 
left join olist.order_payments op 
	on o.order_id = op.order_id 
group by c.customer_id 


--23-topshiriq. Buyurtmalar va mahsulotlar tahlili
--
--Jadvallar:
--- olist_orders_dataset
--- olist_order_items_dataset
--- olist_products_dataset
--Vazifa:
--- Buyurtmalar va mahsulotlar haqidagi ma’lumotlarni chiqar.
--- order_id, order_status, product_id, product_category_name, price ustunlarini ko‘rsat.
--- Mos kelmaydigan yozuvlar ham natijada qolishi kerak.
select o.order_id ,
	   o.order_status ,
	   p.product_id ,
	   p.product_category_name ,
	   oi.price 
from olist.orders o 
full outer join olist.order_items oi 
	on o.order_id = oi.order_id 
full outer join olist.products p 
	on oi.product_id = p.product_id 


--24-topshiriq. Savdo kombinatsiyalari
--
--Jadvallar:
--- olist_sellers_dataset
--- olist_products_dataset
--- olist_orders_dataset
--- olist_order_payments_dataset
--Vazifa:
--- Sotuvchi hududlari, mahsulot kategoriyalari, buyurtma oylari va to‘lov turlarining kombinatsiyalarini chiqar.
--- Har bir kombinatsiya faqat bir marta ko‘rinsin.
--- Natijada takroriy kombinatsiyalar bo‘lmasin.

select distinct 
	  s.seller_id ,
	  p.product_category_name ,
	  EXTRACT(MONTH FROM o.order_purchase_timestamp) AS order_month,
	  op.payment_type
from olist.sellers s 
cross join olist.products p 
cross join olist.orders o 
cross join olist.order_payments op 
	
--25-topshiriq. Bir hududdagi mijozlar
--
--Jadval:
--
--- olist_customers_dataset
--
--Vazifa:
--- Bir xil customer_state va customer_city qiymatlariga ega mijozlarni juftlik qilib chiqar.
--- Har bir hudud va shahar bo‘yicha juftliklar sonini hisobla.
--- Mijoz o‘zi bilan juftlik hosil qilmasin.

select c.customer_city ,
	   c.customer_state ,
	   count(*) as count_nums
from olist.customers c 
join olist.customers c2 
	on c.customer_state = c2.customer_state 
	and c.customer_city = c2.customer_city 
	and c.customer_id < c2.customer_id 
group by c.customer_city , c.customer_state 


--26-topshiriq. Sotuvchi va to‘lovlar tahlili
--
--Jadvallar:
--- olist_sellers_dataset
--- olist_order_items_dataset
--- olist_orders_dataset
--- olist_order_payments_dataset
--Vazifa:
--- Har bir sotuvchi bo‘yicha:
--  - Buyurtmalar statusini chiqar.
--  - Mahsulotlarning umumiy narxini hisobla.
--  - To‘lovlarning umumiy summasini hisobla.
--- Sotuvchining buyurtma tarkibidagi mahsulotlari soni bilan to‘lov yozuvlari soni bir-birini ko‘paytirib yubormasin.
--- Natijadagi summalar haqiqiy qiymatlarni aks ettirsin.

select s.seller_id ,
    o.order_status ,
    sum(oi.price) as sum_price ,
    sum(op.payment_value) as sum_payment
from olist.sellers s 
left join olist.order_items oi 
    on s.seller_id = oi.seller_id 
left join olist.orders o 
    on oi.order_id = o.order_id 
left join olist.order_payments op 
    on o.order_id = op.order_id 
group by s.seller_id , o.order_status 



--27-topshiriq. Mijozlarning umumiy tahlili
--
--Jadvallar:
--- olist_customers_dataset
--- olist_orders_dataset
--- olist_order_payments_dataset
--- olist_order_reviews_dataset
--Vazifa:
--- Har bir mijoz bo‘yicha:
--  - Buyurtmalar sonini hisobla.
--  - To‘lovlarning umumiy summasini hisobla.
--  - O‘rtacha bahosini hisobla.
--- Buyurtmasi, to‘lovi yoki bahosi mavjud bo‘lmagan mijozlar ham natijada qolishi kerak.
--- Bir nechta to‘lov yoki baho yozuvi sababli natijalar noto‘g‘ri ko‘paymasin.

select c.customer_id ,
    count(distinct o.order_id) as count_orders ,
    sum(distinct op.payment_value) as sum_payment ,
    avg(r.review_score) as avg_review
from olist.customers c 
left join olist.orders o 
    on c.customer_id = o.customer_id 
left join olist.order_payments op 
    on o.order_id = op.order_id 
left join olist.order_reviews r 
    on o.order_id = r.order_id 
group by c.customer_id



--28-topshiriq. Buyurtmalar bo‘yicha to‘liq tahlil
--
--Jadvallar:
--- olist_orders_dataset
--- olist_order_items_dataset
--- olist_order_payments_dataset
--- olist_order_reviews_dataset
--Vazifa:
--- Buyurtmalar, mahsulotlar, to‘lovlar va baholar haqidagi ma’lumotlarni birlashtir.
--- order_id, order_status, product_id, price, payment_value, review_score ustunlarini chiqar.
--- Mos kelmaydigan yozuvlar ham natijada qolishi kerak.
--- Bir buyurtmada bir nechta mahsulot, to‘lov yoki baho bo‘lsa, yozuvlar soni qanday o‘zgarishini tahlil qil.

select o.order_id ,
    o.order_status ,
    oi.product_id ,
    oi.price ,
    op.payment_value ,
    r.review_score
from olist.orders o 
full outer join olist.order_items oi 
    on o.order_id = oi.order_id 
full outer join olist.order_payments op 
    on o.order_id = op.order_id 
full outer join olist.order_reviews r 
    on o.order_id = r.order_id


--29-topshiriq. Katta kombinatsion tahlil
--
--Jadvallar:
--- olist_sellers_dataset
--- olist_products_dataset
--- olist_orders_dataset
--- olist_order_payments_dataset
--Vazifa:
--- Sotuvchi hududlari, mahsulot kategoriyalari, buyurtma oylari va to‘lov turlarining barcha mumkin bo‘lgan kombinatsiyalarini chiqar.
--- Har bir kombinatsiya faqat bir marta chiqsin.
--- Yakuniy natijadagi yozuvlar sonini aniqlagin.

select distinct s.seller_state ,
    p.product_category_name ,
    extract(month from o.order_purchase_timestamp) as order_month ,
    op.payment_type
from olist.sellers s 
cross join olist.products p 
cross join olist.orders o 
cross join olist.order_payments op

--30-topshiriq. Bir shaxsga tegishli bir nechta mijoz yozuvlari
--
--Jadval:
--
--- olist_customers_dataset
--
--Vazifa:
--- Bir xil customer_unique_id ga ega bo‘lgan turli customer_id yozuvlarini top.
--- Har bir juftlikni chiqar.
--- Bir xil juftlik ikki marta takrorlanmasin.
--- Har bir customer_id bo‘yicha buyurtmalar sonini ham aniqlagin.

select c.customer_unique_id ,
    c.customer_id ,
    c2.customer_id as customer_id_2 ,
    count(distinct o.order_id) as count_orders
from olist.customers c 
join olist.customers c2 
    on c.customer_unique_id = c2.customer_unique_id 
    and c.customer_id < c2.customer_id 
left join olist.orders o 
    on c.customer_id = o.customer_id 
group by c.customer_unique_id , c.customer_id , c2.customer_id
