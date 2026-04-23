-- 4. Розв’яжіть завдання 3, використовуючи оператор WITH для створення тимчасової таблиці temp. 
-- Якщо ваша версія MySQL більш рання, ніж 8.0, створіть цей запит за аналогією до того, 
-- як це зроблено в конспекті.

use hw03;

with temp as (
    select order_id, quantity
    from order_details
    where quantity > 10
)
select 
    temp.order_id,
    avg(temp.quantity) as avg_q
from temp
group by temp.order_id;