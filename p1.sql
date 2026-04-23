-- 1. Напишіть SQL запит, який буде відображати таблицю order_details та поле 
-- customer_id з таблиці orders відповідно для кожного поля запису з таблиці order_details.
-- Це має бути зроблено за допомогою вкладеного запиту в операторі SELECT.

use hw03; 

select 
    odet.id, odet.order_id, odet.product_id, odet.quantity,
    (
        select ord.customer_id
        from orders as ord
        where ord.id = odet.order_id
    ) as customer_id
from order_details as odet;