--$My approach to solve business problems# Business problems

--first we check what are in our data like no. or rows there names, columns etc 

select * from superstore;
-- here it has row_id,order_date,city,profit,discount etc column.

select * from returns;
-- only two columns which contain order_id and return reasons.

select count(*) total_rows from superstore;
-- by running above query we came to know there are 9994 rows in this table.

select Category from superstore
group by Category

-- it has total 3 category of business which it works 
/* now from above we understood little about this data that it contain multiple columns which is required to understand 
our problem better and find solution from it. in the returns table there are order_id and reaason is given why order has been return
we will use this by joining we identify how many orders reaturn or we can aslo find by resons 
what was the most reason to return so necessary action can be taken*/

--now we find out what the main cause for loss in business where it is loss making how it can be improved

--1. How is the business performing overall? (sales, profit, margin)
select sales, profit , profit/sales*100 as margin from superstore;

--here we can see what are the profit margen for sales of each product we can also sort them by higest sales to lowes to
 

-- we can find sales above  or equaal to 50 margin to how many sales are there which we are making 50 margin
select sales,profit,margin from 
(select sales, profit , profit/sales*100 as margin from superstore) as margin_50
where margin>=50;
--as we can see ther are 140 rows where we are getting 50 and above margion in sales out of 9994

select sales,profit,margin from 
(select sales, profit , profit/sales*100 as margin from superstore) as margin_50
where margin<=-50;
-- as here we have 875 rows where we are on loss equle to 50 or below 50 margin where we lose our money 


--from both query we get to know that generally loos are highe but still it cannot give true picture.

--2. Is the business growing, what is the growth?

/*
-- Before looking for problems, we need to know if the business is
-- growing or shrinking, and whether profit is growing along with sales.
   HOW WE ARE DOING IT:
--  Find out which years are in the data. then we 
--  Add up sales and profit for each year, and work out the margin.
--         (Margin = profit divided by sales, shown as a percentage.) then 
--  Work out growth for each year compared with the previous year 
--         growth % = (this year - last year) / last year x 100
--         We do this for both sales and profit so that we came to know growth between them 

--  For margin, we show the change in percentage points,
--         because margin is already a percentage.
--         (Example: margin going from 10% to 12% is +2 points.)*/

select min(order_date) previous_year, max(order_date) as latest_date from superstore;
--we can starting year is 2018 to 2021 so we have 4 years of data 

select datepart(year,Order_Date) as year ,round(sum(sales),2) as total_sales,round(sum(profit),2) as total_profit,
round(sum(profit)/sum(sales)*100,2) as 
margin  from superstore--if we want up to 2 decimal we can use round function 
group by datepart(year,Order_Date)--if we want order by years so it should be order by  year
order by year;
--above we can see in every year the total sales and profit is and there margin is also there we can see year.
-- now we will find growth in sales, profit.
with total_values as(
select datepart(year,Order_Date) as year ,round(sum(sales),2) as total_sales,round(sum(profit),2) as total_profit,
round(sum(profit)/sum(sales)*100,2) as 
margin  from superstore
group by datepart(year,Order_Date))
select *,(total_sales-lag(total_sales) over (order by year)) /lag(total_sales) over (order by year)*100 
as growth_sales ,(total_profit-lag(total_profit) over (order by year))/lag(total_profit) over (order by year)*100
as growth_profit,(margin-lag(margin) over (order by year)) as growth_margin from total_values
order by year
/*above query we get growth year wise in sales profit the is kpi i have taken to solve the question this is how decide the growth wherether it is growing or not 
this data tell us about growth story of business as we can see in betwwen 18-19 the sales is gone negatiove but profit grows by decent 
in 2020 the sales growth is high and profit is alos high but if we see margin it is less as so based on an ideal desicon can be taken.*/

--3.Which sub-categories sell a lot but make little or negative profit?
--now to answes this question what we will do we will first find out top 50 sub categories if more then 50 sub categories
--who make lot of sell 
--and out of them who make less profit this is how we will identify but give less profit 

select distinct sub_category from superstore;
-- here we have total 17 sub category 
-- to answer we need to find out mrgin but sub ctegory so we came to know which sub category making less profit dispite huge sales 
--and we can figure out wherer cost increases so we can reduce cost without impacting the output.
with total_values as (
select sub_category,sum(sales)as total_sales, sum(profit) as total_profit,sum(profit)/sum(sales)*100 as margin from superstore
group by Sub_Category
)
select * , case when margin<0 then 'loos making'
when margin >=0 and margin< 10 then 'low profit'
when margin >=10 and margin< 30 then 'ok profit' else 'best profit' end as profit_status from total_values  order by total_sales desc;




with total_values as (
select sub_category,sum(sales)as total_sales, sum(profit) as total_profit,sum(profit)/sum(sales)*100 as margin from superstore
group by Sub_Category
)
select * , case when margin<0 then 'loos making'
when margin >=0 and margin< 10 then 'low profit'
when margin >=10 and margin< 30 then 'ok profit' else 'best profit' end as profit_status from total_values  order by margin asc;

-- we can have just ctreated an profit status to make it simpler to understand now we can put order by margin or profit status alphabetical
--orderor low and ok profit . or you can order then by sales as well to see which are giving hgh sell but falling in low category or 
--negative.

--4. At what discount level do orders start losing money?

-- we see how many discount are here 
select distinct discount from superstore;

--now we know there are these band of discount now we see margins where oit start losing money so what level it start in negative 

select discount,sum(sales)as total_sales, sum(profit) as total_profit,round(sum(profit)/sum(sales)*100,2) as margin from superstore
group by Discount
order by Discount;

-- We can see at the start that we start losing money when we increase the discount level from 0.3 (meaning 30%), which is used so it's a loss for the firms.
-- Solution: what they can do is they can just put their discount rate at 0.1 to 0.2 to have stable returns, although it also matters
-- the time, month, demand, and need of the product category; different products have different demand, and based on that, discounts should be decided.
-- We cannot just put the same discount for all products, so it varies by category and product.

--5. Which regions and states are loss-making?

select Region,state,sum(sales)as total_sales, sum(profit) as total_profit,round(sum(profit)/sum(sales)*100,2) as margin from superstore
group by Region,state
having round(sum(profit)/sum(sales)*100,2)<0
order by total_profit;

---- We can see there are regions and states that are loss-making, and within these regions and states, some are either loss-making or generating lower profit.
-- What an organisation needs to do to identify the main causes of this transportation, loading, and unloading what are the main causes of failure and loss for the business?

--6. How many orders are returned, and how much total sales value is that?

-- need order table here two tables are there how much sales values got returned 

select * from returns

--296 orders has been return as we can see there are only 296 rows.

select s.order_id,sum(s.sales) as total_sales from superstore s
inner join returns r on s.Order_ID=r.order_id
group by s.Order_ID;

-- we got from the total sales values for each product that got return 
with total_sales_return_value as (
select s.order_id,sum(s.sales) as total_sales from superstore s
inner join returns r on s.Order_ID=r.order_id
group by s.Order_ID)

select sum(total_sales) as return_value from total_sales_return_value;

--by running above query we found that total sales value is 180504.2779 


select count(distinct s.order_id) as no_of_orders,sum(s.sales) as total_sales from superstore s
inner join returns r on s.Order_ID=r.order_id--without grouping we can also do that simple way 



--7. Which categories, regions and ship modes have the most returns?

-- Now, from this question, we found which categories have the highest returns, 
--which region we received the most returns from, and which ship mode has the most returns, so we can make necessary changes—
--for example, if a ship mode causes returns due to taking too long, or if a region has high returns because that particular category 
--isn't in demand there.
-- We need this breakdown of returned orders for every column, such as category. , 
select s.category,count(distinct s.order_id) as total_orders , count( distinct r.order_id) as return_orders 
from superstore s
left join returns r on s.order_id=r.order_id
group by s.category

union all

select s.Region,count(distinct s.order_id) as total_orders , count( distinct r.order_id) as return_orders 
from superstore s
left join returns r on s.order_id=r.order_id
group by s.Region

union all

select s.Ship_Mode,count(distinct s.order_id) as total_orders , count( distinct r.order_id) as return_orders 
from superstore s
left join returns r on s.order_id=r.order_id
group by s.Ship_Mode
order by return_orders desc;

--as seperate for each and join them by union all to see in simgle table this show the result total orders 
--was there and out of them this much is retured based on we get true value of it .

--8. Why do customers return products? (return reasons)
--here we need to seach what are the reasons 
select return_reason , count (return_reason) as no_of_returns from returns
group by return_reason
order by no_of_returns desc;
 --here we can see the higestnumber of returned orders are for the wrong iteams it means here need to work on 
 --this is the key area where it need to focus on need an improvement.

 --other way to make this more insigntfull and better if say by finding sales values how much we loss just by 
 --these mistake give better answers 

 select r.return_reason , count (distinct r.order_id) as no_of_returns , sum(s.sales) as total_sales from returns r
 inner join superstore s on r.order_id=s.order_id
group by return_reason
order by no_of_returns desc;

-- This is why it's here: instead of taking r.return_reason, we took the order field because we're joining them.
-- Here, you can see the total loss for this particular reason, and it's lowest for the others.

--9. How much profit is lost because of returns?
 select r.return_reason,count(distinct s.order_id) as no_of_returns ,sum(s.profit) as profit_lost from superstore s
 inner join returns r on s.Order_ID=r.order_id
 group by r.return_reason
 order by no_of_returns desc;

 -- these ate profit which is retured by firm to customers even in some the negative they where not in profit 

 --10. Who are the best customers, and how many come back?
-- Now we have to define who the best customer is, so the best customer will be the one who gives high profit;
--here we are not saying how much discount we have given.
-- Instead of taking sales, we prefer profit over sales because sales can give the wrong number—some show a high sales value,
--but we don't know the discount. Here we assume that
-- profit is after all discounts, so that will be a good way to identify the best customers.
-- We consider the top 50 best customers by profit. 

 select top 50 customer_id,customer_name,count(distinct order_id) as total_orders, sum(profit) as profit from superstore
 group by Customer_ID,customer_name
 order by profit desc;

-- Here we can see the best customers; we prioritised those things. This is the best customer part now another part of the question says
-- how many come back. This is treated as different.
with total_customers as (
    select customer_id, count(distinct order_id) as orders
    from superstore
    group by customer_id)
select count(*) as total_customers, sum(case when orders > 1 then 1 else 0 end) as repeat_customers from total_customers;
-- Here above, we see the logic we used: we counted every customer with distinct orders so that customers do not repeat.
-- After that, it says the total customers who returned basically ordered twice, so it should be more than one order. So we do a sum and
-- use a CASE statement where orders should be more than one, else zero, so the sum will add them up, and zero values will have no big effect, 
--giving the exact result. 



