select * from df_orders;

-- 1# find top 10 highest revenue generating products


--select top 10 product_id, sum(sale_price) as revenue 
--from df_orders
--group by product_id
--order by revenue desc 

--2#find top 5 highest selling products in each region

--with cte as(
--select region, product_id, sum(sale_price) as sales
--from df_orders
--group by region, product_id)
--select * from(
--select *, ROW_NUMBER() over(partition by region order by sales desc) as rn
--from cte) A
--where rn<=5


--3# find month over month  growth comparison for 2022 and  2023  sales  eg: jan 2022 vs jan 2023

--with cte as(
--select year(order_date) as sale_year, month(order_date) as sale_month, sum(sale_price) as sales
--from df_orders
--group by year(order_date) , month(order_date)
----order by year(order_date) , month(order_date)
--)
--select sale_month
--, sum(case when sale_year=2022 then sales else 0 end) as sales_2022
--, sum(case when sale_year=2023 then sales else 0 end) as sales_2023
--from cte
--group by sale_month
--order by sale_month

-- 4# for each category  which month had highest sales

--with cte as(
--select category, 
--month(order_date) as sale_month, 
--year(order_date) as sale_year, 
--sum(sale_price) as sales
--from df_orders
--group by category, 
--month(order_date), 
--year(order_date)
--)
--select * from (
--select *,
--ROW_NUMBER() over(partition by category order by sales desc) as rn
--from cte
--) a where rn=1


--5# which subcategory  has highest growth by profit in 2023  compared to 2022


--subcategories and profit with year

with cte as 
(
select sub_category, sum(sale_price) as sales, year(order_date) as  sales_year
from df_orders
group by sub_category, year(order_date)
--order by sub_category, sales desc
) 
, cte2 as (
select sub_category,
sum(case when sales_year=2022 then sales else 0 end) as sales_2022,
sum(case when sales_year=2023 then sales else 0 end) as sales_2023
from cte
group by sub_category
)
select top 1 *
, (sales_2023-sales_2022)*100/sales_2022
from cte2
order by (sales_2023-sales_2022)*100/sales_2022


