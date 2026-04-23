-- 2. Напишіть SQL запит, який буде відображати таблицю order_details. 
-- Відфільтруйте результати так, щоб відповідний запис із таблиці orders виконував умову shipper_id=3.
-- Це має бути зроблено за допомогою вкладеного запиту в операторі WHERE.

use hw03; 

select *
from order_details as odet
where odet.order_id in (
    select ord.id
    from orders as ord
    where ord.shipper_id = 3
);