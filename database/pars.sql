-- SQLite
WITH espresso AS(

SELECT sum(item_net_quantity) as espresso
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_category_name IN ('Latte','Featured','Seasonals')
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')

UNION ALL

SELECT sum(item_net_quantity) as espresso
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_category_name IN ('Latte','Featured','Seasonals')
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-14 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-7 days')

UNION ALL

SELECT sum(item_net_quantity) as espresso
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_category_name IN ('Latte','Featured','Seasonals')
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-21 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-14 days')
),

traditional AS(

SELECT sum(item_net_quantity) as traditional
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_category_name = 'Traditional Drinks'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')

UNION ALL

SELECT sum(item_net_quantity) as traditional
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_category_name = 'Traditional Drinks'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-14 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-7 days')

UNION ALL

SELECT sum(item_net_quantity) as traditional
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_category_name = 'Traditional Drinks'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-21 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-14 days')  
),

drip AS(

SELECT sum(item_net_quantity) as drip
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Daily Brew'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  

UNION ALL

SELECT sum(item_net_quantity) as drip
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Daily Brew'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-14 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-7 days')

UNION ALL

SELECT sum(item_net_quantity) as drip
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Daily Brew'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-21 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-14 days')
),

cb AS(
SELECT sum(item_net_quantity) as cb
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Cold Brew'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  

UNION ALL

SELECT sum(item_net_quantity) as cb
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Cold Brew'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-14 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-7 days')

UNION ALL

SELECT sum(item_net_quantity) as cb
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Cold Brew'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-21 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-14 days')  
),

morning_glory AS(
SELECT sum(item_net_quantity) as morning_glory
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Morning Glory'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')      

UNION ALL

SELECT sum(item_net_quantity) as morning_glory
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Morning Glory'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-14 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-7 days')

UNION ALL

SELECT sum(item_net_quantity) as morning_glory
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name = 'Morning Glory'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-21 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-14 days')
),

conc AS(
SELECT sum(item_net_quantity) as conc
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name LIKE '%Concentrate%'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  

UNION ALL

SELECT sum(item_net_quantity) as conc
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name LIKE '%Concentrate%'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-14 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-7 days')  

UNION ALL

SELECT sum(item_net_quantity) as conc
FROM item_sales i
JOIN orders o
    ON i.order_id = o.order_id
WHERE item_name LIKE '%Concentrate%'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-21 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-14 days')  
),

add_shot AS(
SELECT SUM(mod_net_quantity) as add_shot
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'Add Shot'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  

UNION ALL

SELECT SUM(mod_net_quantity) as add_shot
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'Add Shot'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-14 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-7 days')

UNION ALL

SELECT SUM(mod_net_quantity) as add_shot
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'Add Shot'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-21 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-14 days')
),

decaf AS(

SELECT SUM(mod_net_quantity) as decaf
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'Decaf'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  

UNION ALL

SELECT SUM(mod_net_quantity) as decaf
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'Decaf'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-14 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-7 days')   

UNION ALL

SELECT SUM(mod_net_quantity) as decaf
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'Decaf'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-21 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-14 days')  
),

halfcaf AS(

SELECT SUM(mod_net_quantity) as halfcaf
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'HalfCalf'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-7 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0')  

UNION ALL

SELECT SUM(mod_net_quantity) as halfcaf
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'HalfCalf'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-14 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-7 days')

UNION ALL

SELECT SUM(mod_net_quantity) as halfcaf
from modifiers m
JOIN orders o
    ON m.order_id = o.order_id
WHERE mod_name = 'HalfCalf'
AND order_location = 'Old Townsite'
AND date(substr(o.order_date,1,10)) >= date('now', '-6 days', 'weekday 0', '-21 days')
AND date(substr(o.order_date,1,10)) <  date('now', '-6 days', 'weekday 0', '-14 days')
),

bar_sales AS(
SELECT
    ROUND(
    ((SELECT ROUND(AVG(espresso),0) FROM espresso) + 
    (SELECT ROUND(AVG(add_shot),0) FROM add_shot) +
    (SELECT ROUND(AVG(halfcaf)/2,0) FROM halfcaf))
    *18*0.0022/5,0) AS Palo_Alto,

    ROUND(((SELECT ROUND(AVG(traditional),0) FROM traditional)*18*0.0022/5) +
    ((SELECT ROUND(AVG(drip),0) FROM drip)*18*0.0022/5),0) AS SO,

    ROUND((SELECT ROUND(AVG(cb),0) FROM cb)*16/512,0) AS cb,

    ROUND(((SELECT ROUND(AVG(morning_glory),0) FROM morning_glory)*12/32/8) +
    ((SELECT ROUND(AVG(conc),0) FROM conc)/8),0) AS conc,
    
    ROUND((
    (SELECT ROUND(AVG(decaf),0) FROM decaf) +
    (SELECT ROUND(AVG(halfcaf)/2,0) FROM halfcaf)
    )*18*0.0022/5,0) AS decaf
),

all_sales AS (

    SELECT
        TRIM(whsl_item_name) AS item_name,
        TRIM(whsl_item_variation_name) AS variation_name,
        date(substr(whsl_inv_date,1,10)) AS sale_date,
        whsl_item_quantity AS qty
    FROM whsl_line_items

    UNION ALL

    SELECT
        TRIM(online_item_name),
        TRIM(online_item_var1),
        date(substr(o.order_date,1,10)),
        online_item_quantity
    FROM online_orders oo
    JOIN orders o ON oo.order_id = o.order_id

    UNION ALL

    SELECT
        TRIM(i.item_name),
        TRIM(i.item_variation_name),
        date(substr(o.order_date,1,10)),
        i.item_net_quantity
    FROM item_sales i
    JOIN orders o ON i.order_id = o.order_id
    WHERE i.item_category_name = 'Whole Bean Coffee'
    AND order_location = 'Old Townsite'
),

weekly_sales AS (
    SELECT
        TRIM(item_name) AS item_name,
        TRIM(variation_name) AS variation_name,
        SUM(qty) AS total_qty
    FROM all_sales
    WHERE sale_date >= date('now', '-8 days')
    GROUP BY TRIM(item_name), TRIM(variation_name)

    UNION ALL

    SELECT
        TRIM(item_name) AS item_name,
        TRIM(variation_name) AS variation_name,
        SUM(qty)
    FROM all_sales
    WHERE sale_date >= date('now', '-15 days') AND sale_date < date('now', '-8 days')
    GROUP BY TRIM(item_name), TRIM(variation_name)

    UNION ALL

    SELECT
        TRIM(item_name) AS item_name,
        TRIM(variation_name) AS variation_name,
        SUM(qty)
    FROM all_sales
    WHERE sale_date >= date('now', '-22 days') AND sale_date < date('now', '-15 days')
    GROUP BY TRIM(item_name), TRIM(variation_name)
),

avg_pars AS (
    SELECT 
        item_name,
        variation_name,
        ROUND(
            AVG(total_qty)
            +
            CASE
                WHEN item_name = 'Palo Alto Blend'
                 AND variation_name = '5lb'
                THEN (SELECT Palo_Alto FROM bar_sales)
                ELSE 0
            END
            +
            CASE
                WHEN item_name = 'Decaf Peru'
                 AND variation_name = '5lb'
                THEN (SELECT decaf FROM bar_sales)
                ELSE 0
            END
            +
            CASE
                WHEN item_name = 'Black Star Blend'
                 AND variation_name = 'Cold Brew Prep (3lbs)'
                THEN (SELECT cb FROM bar_sales)
                ELSE 0
            END
            +
            CASE
                WHEN item_name IN ('Colombia Supremo', 'Costa Rica Sonora', 'Brazil', 'Sumatra', 'Ethiopia Yirgacheffe Washed')
                 AND variation_name = '5lb'
                THEN ((SELECT SO FROM bar_sales)/3)
                ELSE 0
            END
        ) AS avg_qty
    FROM weekly_sales
    GROUP BY item_name, variation_name

    UNION ALL

    SELECT
    'Black Star Blend' AS item_name,
    'CB concentrate' AS variation_name,
    (SELECT conc FROM bar_sales) AS avg_qty
)

SELECT *
FROM avg_pars;