use Sales_DB

--Task 1--

select PRODUCT ,round(sum (TotalPrice),0) [Total Sales per Product]
from Sales_Data
group by PRODUCT
order by sum (TotalPrice) desc

--Task 2--
select PaymentMethod,round(Avg (TotalPrice),0) [To]
from Sales_Data
group by PaymentMethod
order by Avg (TotalPrice) desc

--Task 3--

select OrderStatus , count(OrderStatus)[count of order statues], Sum(TotalPrice) [total money]
from Sales_Data
group by OrderStatus 
order by count(OrderStatus) desc

--Task 4--
select ReferralSource,round(sum(TotalPrice),0)
from Sales_Data
group by ReferralSource
having sum(TotalPrice)>=50000
order by sum(TotalPrice) desc

--Task 5--
SELECT Product ,count(case when CouponCode in('WINTER15','FREESHIP','SAVE10') then 1 end )[with coupon],
                count(case when CouponCode ='DIRECT' then 1 end) [without coupon]
FROM Sales_Data
GROUP BY Product
order  by [with coupon] desc

--Task 6--

select Product, sum (Quantity) [Total_Quantity], AVG(UnitPrice) [Average_Price]
from Sales_Data
group by Product
order by [Total_Quantity] desc

--Task 7--

SELECT PaymentMethod,
  COUNT(*) AS Total_Orders,
  COUNT(CASE WHEN OrderStatus='Cancelled' THEN 1 END) AS Cancelled_Orders,
  ROUND(
    COUNT(CASE WHEN OrderStatus='Cancelled' THEN 1 END)
    * 100.0 / COUNT(*), 0
  ) AS cancel_rate_pct
FROM Sales_Data
GROUP BY PaymentMethod
ORDER BY cancel_rate_pct DESC;

--Task 8--

select product ,sum (TotalPrice)[lost per Product]
from Sales_Data
where OrderStatus in ('Returned' ,'Cancelled')
group by Product
order by [lost per Product] desc

--Task 9--
SELECT ReferralSource,
  COUNT(*) AS orders,
  SUM(TotalPrice) AS total_revenue,
  ROUND(AVG(TotalPrice),2) AS avg_order_value,
  CASE WHEN AVG(TotalPrice) > 1000
       THEN 'High Value'
       ELSE 'Standard' END AS tier
FROM Sales_Data
GROUP BY ReferralSource
ORDER BY avg_order_value DESC;

--Task 10--
SELECT Product,
  ROUND(AVG(UnitPrice),2) AS avg_unit_price,
  RANK() OVER (
    ORDER BY AVG(UnitPrice) DESC
  ) AS price_rank
FROM Sales_Data
GROUP BY Product;
