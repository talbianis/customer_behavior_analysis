
select gender, sum ("purchase_amount_(usd)") as revenue
from customer_behavior
group by gender

--which customer used a discount but still spend more then the averag purchase amount
select customer_id,"purchase_amount_(usd)" 
from customer_behavior
where discount_applied ='Yes' 
and "purchase_amount_(usd)" >= (select avg("purchase_amount_(usd)") from customer_behavior)

-- top 5 product with the highest review rating
select item_purchased, round(avg(review_rating::numeric),2) as avgreview 
from customer_behavior
group by item_purchased
order by avgreview  desc
limit 5
--compare the avrage purchase betwwen standar and express shiping 
select shipping_type, Round (avg("purchase_amount_(usd)"),2) 
from customer_behavior
where shipping_type in('Standard','Express')
group by shipping_type

--which 5 product hav the hisghest pourcentage purchase with discount applied
select item_purchased ,round(100*sum(case when discount_applied='Yes' then 1 else 0 end)/count(*),2) as discount_pourcentage
from customer_behavior 
group by item_purchased
order by discount_pourcentage desc
limit 5;
--do subsribed customer spend mor ?compare averga spend and tootal revenue between subscribers and no subscibers 
select subscription_status,
count(customer_id) as total_custo,
round(avg("purchase_amount_(usd)"),2) as averag_amount,
round(sum("purchase_amount_(usd)"),2) as sum_of_amount
from customer_behavior
group by subscription_status
order by averag_amount,sum_of_amount desc;

--segment customer into new returning and loyal
with customer_type as(
select customer_id, previous_purchases,
case 
when previous_purchases=1 then 'new'
when previous_purchases between 2 and 10 then 'returnig'
else 'loyal'
end as customer_Segment
from customer_behavior
)
select customer_Segment ,count(*) as"number_of_customers" 
from customer_type
group by customer_Segment
---which are the top 3 most purchased pruduct within each categori
SELECT category, item_purchased, purchase_count
FROM (
    SELECT category,
           item_purchased,
           COUNT(*) AS purchase_count,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY COUNT(*) DESC) AS rn
    FROM customer_behavior
    GROUP BY category, item_purchased
) ranked
WHERE rn <= 3;
--are customer who are repeat buyers more than 5 previous purchases also likely to subscribe
select subscription_status,
count (customer_id) as repeat_buyers
from customer_behavior
where previous_purchases > 5
group by subscription_status
-- what is the revenue contribution of each groupe
select age_group,
sum("purchase_amount_(usd)") as revenu
from customer_behavior
group by age_group
order by revenu desc
