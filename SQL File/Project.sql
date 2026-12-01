/* 1. Initial Exploration (15 points)
o Check the structure & characteristics of the dataset.*/ 
use target_brazil;
SHOW TABLES;

Describe customers;
Describe geolocation;
Describe order_items;
Describe order_reviews;
Describe orders;
Describe payments;
Describe products;
Describe sellers;

/* o Data type of all columns in the "customers" table.*/

Describe customers;

/* o Get the time range between which the orders were placed.*/ 

select concat(min(order_purchase_timestamp),' - ',max(order_purchase_timestamp)) as 'Time Range'
 from orders;

/*o Count the cities & states of customers who ordered during the given period */

SELECT
    COUNT(DISTINCT c.customer_city) AS total_cities,
    COUNT(DISTINCT c.customer_state) AS total_states
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;

/* 2. IN_DEPTH EXPLORATION
o Identify trends in the number of orders placed over the years.*/

select  
      year(order_purchase_timestamp) as 'Year' , 
     count(*) as 'Total Orders'
from orders
group by  year(order_purchase_timestamp)
order by year(order_purchase_timestamp);

/* o Detect any monthly seasonality in the number of orders. */

select  date_format(order_purchase_timestamp, '%Y-%m') as 'Month',
          count(*) as 'Total Orders'
from orders
group by date_format(order_purchase_timestamp, '%Y-%m')
order by date_format(order_purchase_timestamp, '%Y-%m');

/* o Determine the time of day when Brazilian customers mostly place orders (Dawn, Morning,
    Afternoon, or Night).*/ 

Select 
case when hour(order_purchase_timestamp) >= 0
             and hour(order_purchase_timestamp) < 6
            then 'Dawn'

       when hour(order_purchase_timestamp) >= 6
             and hour(order_purchase_timestamp) < 12
            then 'Morning'

        when hour(order_purchase_timestamp) >= 12
             and hour(order_purchase_timestamp) < 18
            then 'Afternoon'

        else 'Night'
    end as time_of_day,
    count(*) as 'Total Orders'
from orders
group by time_of_day;

/* 3. EVOLUTIION OF E-COMMERCE ORDERS IN BRAZIL
o Month-on-month number of orders placed in each state.*/

select year(o.order_purchase_timestamp) as 'year', 
           c. customer_state, date_format(o. order_purchase_timestamp,'%M')  as 'Month',
           count(*) as 'Total Orders'
from orders as o
join customers as c
on o.customer_id= c.customer_id
group by c.customer_state,
                year(o.order_purchase_timestamp),
				month(o.order_purchase_timestamp),
                date_format(o. order_purchase_timestamp,'%M')
order by year(o.order_purchase_timestamp),  month(o.order_purchase_timestamp),  c.customer_state;
 
/* o Distribution of customers across all states. */

Select customer_state, count(*) as total_customers,
concat(round((count(*)/(select count(*) from customers))*100,2),'%') as 'Percentage'
from customers
group by customer_state
order by total_customers desc;

/* 4. IMPACT ON ECONOMY
o Analyze money movement by looking at order prices, freight, and other factors. */

select count(distinct order_id) as 'Total_Id',
          round(sum(price),2) as 'Total_Price',
          round(sum(freight_value),2) as 'Total_Freight_Value',
          round(sum(price + freight_value),2) as 'Total_order_value',
          round(avg(price),2) as 'Average Price',
          round(avg(freight_value),2) as 'Average_freight'
from order_items ;

/* o Calculate the percentage increase in the cost of orders from 2017 to 2018 (Jan-Aug). */ 

select round((
sum(case when year(o.order_purchase_timestamp) = 2018 then oi.price else 0 end) 
-
sum(case when year(o.order_purchase_timestamp) = 2017 then oi.price else 0 end) )
/
sum(case when year(o.order_purchase_timestamp) = 2017 then oi.price else 0 end)*100,2)
as 'Percentage Increase'
from orders as o
join order_items as oi
on o.order_id = oi.order_id
where month(o.order_purchase_timestamp) between 1 and 8
and year(o.order_purchase_timestamp) in (2017, 2018);



/* o Calculate the total & average value of order prices and freight for each state. */

Select c.customer_state,
            round(sum(oi.price),2) as 'Total Order Price',
            round(avg(oi.price),2) as 'Average Order price',
            round(sum(oi.freight_value),2) as 'Total_Freight',
            round(avg(oi.freight_value),2) as 'Average Freight'
from customers as c
join orders as o
on c.customer_id= o.customer_id
join order_items as oi
on o.order_id = oi.order_id
group by c.customer_state
order by c.customer_state;

/* 5. ANALYSIS ON SALES, FREIGHT, AND DELIVERY TIME */ 
/* o Calculate the delivery time and the difference between estimated and actual delivery dates. */

Select cast(order_delivered_customer_date as date ) as Delivered_Date,
			cast(order_estimated_delivery_date as date) as Estimated_Date,
            datediff(order_delivered_customer_date, order_purchase_timestamp) as 'Delivery_Time',
            datediff( cast(order_estimated_delivery_date as date), cast(order_delivered_customer_date as date )) as 'Date_Difference'
from orders;

/* o Identify the top 5 states with the highest & lowest average freight values. */

Select s.seller_state, 
           round(avg(freight_value),2) as 'maximum  average freight value' from
 order_items as o
 join sellers as s
 on o.seller_id= s.seller_id
group by s.seller_state
order by avg(freight_value) desc
limit 5  ;

Select s.seller_state, 
           round(avg(freight_value),2) as 'minimum  average freight value' from
 order_items as o
 join sellers as s
 on o.seller_id= s.seller_id
group by s.seller_state
order by avg(freight_value) asc
limit 5  ;

/* o Identify the top 5 states with the highest & lowest average delivery times. */

Select c.customer_state, round(avg(datediff(o.order_delivered_customer_date,o.order_purchase_timestamp)),2)  as 'Average Delivery Time'
from orders as o 
join customers as c
on o.customer_id= c.customer_id
where p.order_delivered_customer_date is not null
group by c.customer_state
order by round(avg(datediff(o. order_delivered_customer_date,o.order_purchase_timestamp)),2) desc
limit 5;

Select c.customer_state, round(avg(datediff(o.order_delivered_customer_date,o.order_purchase_timestamp)),2)  as 'Average Delivery Time'
from orders as o 
join customers as c
on o.customer_id= c.customer_id
Where  o.order_delivered_customer_date is not null
group by c.customer_state
order by round(avg(datediff(o. order_delivered_customer_date,o.order_purchase_timestamp)),2) asc
limit 5;

/* o Identify the top 5 states where delivery is faster than the estimated date. */

select c.customer_state, 
          count(*) as 'Early_deliveries'
from orders as o
join customers as c
on o.customer_id=c.customer_id
where o.order_delivered_customer_date < o.order_estimated_delivery_date
group by c.customer_state
order by Early_deliveries desc 
limit 5;

/* 6. ANALYSIS BASED ON PAYMENTS  */
/* o Month-on-month number of orders placed using different payment types. */

Select date_format(o. order_purchase_timestamp,"%Y-%M") as 'Year and Month',
           p. payment_type,
            count(distinct o.order_id) as 'Total Orders'
 from payments as p
 join orders as o
 on p.order_id= o.order_id
 group  by date_format(o. order_purchase_timestamp,"%Y-%M"), payment_type
 order by date_format(o. order_purchase_timestamp,"%Y-%M"),
                  p. payment_type ;

/* o Number of orders based on payment installments. */

select payment_installments, count(distinct order_id) as 'Total'
 from payments
 group by payment_installments
 order by payment_installments;

