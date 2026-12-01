SELECT
    TRIM(i.item_name) AS item_name,
    TRIM(i.item_variation_name) AS variation_name,
    sum(i.item_net_quantity) AS qty
FROM item_sales i
JOIN orders o ON i.order_id = o.order_id
WHERE i.item_category_name = 'Whole Bean Coffee'
AND order_location = 'Friendswood'
AND date(substr(o.order_date,1,10)) >= date('now', '-8 days')
GROUP BY TRIM(item_name), TRIM(variation_name);
