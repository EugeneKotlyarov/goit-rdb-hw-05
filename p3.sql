-- 3. Напишіть SQL запит, вкладений в операторі FROM, 
-- який буде обирати рядки з умовою quantity>10 з таблиці order_details. 
-- Для отриманих даних знайдіть середнє значення поля quantity — групувати слід за order_id.

use hw03;

select 
    tmp_tbl.order_id,
    avg(tmp_tbl.quantity) as avg_q
from (
    select order_id, quantity
    from order_details
    where quantity > 10
) as tmp_tbl
group by tmp_tbl.order_id;