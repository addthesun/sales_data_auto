-- SQLite
WITH all_sales AS (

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
        SUM(qty) AS total_qty
    FROM all_sales
    WHERE sale_date >= date('now', '-15 days') AND sale_date < date('now', '-8 days')
    GROUP BY TRIM(item_name), TRIM(variation_name)

    UNION ALL

    SELECT
        TRIM(item_name) AS item_name,
        TRIM(variation_name) AS variation_name,
        SUM(qty) AS total_qty
    FROM all_sales
    WHERE sale_date >= date('now', '-22 days') AND sale_date < date('now', '-15 days')
    GROUP BY TRIM(item_name), TRIM(variation_name)
)

SELECT 
    item_name, 
    variation_name, 
    ROUND(AVG(total_qty)) AS avg_qty
FROM weekly_sales
GROUP BY TRIM(item_name), TRIM(variation_name)