-- SQLite
UPDATE online_orders
SET online_item_name = online_item_var1,
    online_item_var1 = online_item_name
WHERE online_item_name LIKE '%Subscription%';

UPDATE online_orders
SET online_item_var1 = online_item_var2,
    online_item_var2 = online_item_var1
WHERE online_item_var1 LIKE '%Subscription%';

UPDATE whsl_line_items
SET whsl_item_name = REPLACE(whsl_item_name, ' Wholesale', '')
WHERE whsl_item_name LIKE '%Wholesale%';

UPDATE online_orders
SET online_item_name = 'Palo Alto Blend'
WHERE online_item_name LIKE '%Palo%';

UPDATE online_orders
SET online_item_name = 'Black Star Blend'
WHERE online_item_name LIKE '%Black%';

UPDATE online_orders
SET online_item_name = 'Colombia Supremo'
WHERE online_item_name LIKE '%Colombia%'
or online_item_name = 'Colombia Huila Supremo';

UPDATE online_orders
SET online_item_name = 'Costa Rica Sonora'
WHERE online_item_name LIKE '%Costa%';

UPDATE online_orders
SET online_item_name = 'Brazil'
WHERE online_item_name LIKE '%Brazil%';

UPDATE online_orders
SET online_item_name = 'Sumatra'
WHERE online_item_name LIKE '%Sumatra%';

UPDATE online_orders
SET online_item_name = 'Ethiopia Yirgacheffe Washed'
WHERE online_item_name LIKE '%Ethiopia%';

UPDATE item_sales
SET item_name = 'Ethiopia Yirgacheffe Washed'
WHERE item_name LIKE '%Ethiopia%';

UPDATE whsl_line_items
SET whsl_item_name = 'Ethiopia Yirgacheffe Washed'
WHERE whsl_item_name LIKE '%Ethiopia%';

UPDATE whsl_line_items
SET whsl_item_variation_name = 'CB concentrate'
WHERE whsl_item_variation_name LIKE '%CB%';

UPDATE online_orders
SET online_item_name = 'Decaf Peru'
WHERE online_item_name LIKE '%Decaf%';

UPDATE item_sales
SET item_variation_name = '2lb'
WHERE item_variation_name = trim('2 LB');

UPDATE item_sales
SET item_variation_name = '5lb'
WHERE item_variation_name = trim('5 LB');

UPDATE online_orders
SET online_item_var1 = '2lb'
WHERE online_item_var1 = trim('2 LB');

UPDATE online_orders
SET online_item_var1 = '5lb'
WHERE online_item_var1 = '5 LB';

UPDATE online_orders
SET online_item_var1 = '12oz'
WHERE online_item_var1 = '12 OZ';

UPDATE online_orders
SET online_item_var1 = '4oz'
WHERE online_item_var1 = 'SAMPLE (4 OZ)'
or online_item_var1 = 'SAMPLE (4OZ)';

