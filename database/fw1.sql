-- SQLite
WITH espresso AS(

SELECT sum(item_net_quantity) as espresso
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_category_name IN ('Latte','Featured','Seasonals')
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')

),

traditional AS(

SELECT sum(item_net_quantity) as traditional
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_category_name = 'Traditional Drinks'
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')

),

drip AS(

SELECT sum(item_net_quantity) as drip
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Daily Brew'
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  

),

cb AS(
SELECT sum(item_net_quantity) as cb
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Cold Brew'
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
  
),

morning_glory AS(
SELECT sum(item_net_quantity) as morning_glory
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Morning Glory'
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')      

),

conc AS(
SELECT sum(item_net_quantity) as conc
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name LIKE '%Concentrate%'
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  

),

add_shot AS(
SELECT SUM(mod_net_quantity) as add_shot
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'Add Shot'
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  

),

decaf AS(

SELECT SUM(mod_net_quantity) as decaf
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'Decaf'
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')   
),

halfcaf AS(

SELECT SUM(mod_net_quantity) as halfcaf
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'HalfCalf'
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  
),

bar_sales AS(
SELECT
    ROUND(
    ((SELECT espresso FROM espresso) + 
    (SELECT add_shot FROM add_shot) +
    (SELECT halfcaf/2 FROM halfcaf))
    *18*0.0022/5,0) AS Palo_Alto,

    ROUND(((SELECT traditional FROM traditional)*18*0.0022/5) +
    ((SELECT drip FROM drip)*18*0.0022/5),0) AS SO,

    ROUND((SELECT cb FROM cb)*16/512,0) AS cb,

    ROUND((SELECT morning_glory FROM morning_glory)*12/32/8) AS conc,
    
    ROUND((
    (SELECT ROUND(SUM(decaf),2) FROM decaf) +
    (SELECT ROUND(SUM(halfcaf)/2,2) FROM halfcaf)
    )*18*0.0022/5,2) AS decaf
)
SELECT *
FROM bar_sales;