-- 5. Створіть функцію з двома параметрами, яка буде ділити перший параметр на другий. 
-- Обидва параметри та значення, що повертається, повинні мати тип FLOAT.

-- Використайте конструкцію DROP FUNCTION IF EXISTS. 
-- Застосуйте функцію до атрибута quantity таблиці order_details. 
-- Другим параметром може бути довільне число на ваш розсуд.

drop function if exists divide_a_b;

delimiter //

create function divide_a_b (a float, b float)
returns float
deterministic
begin
    return a / b;
end //

delimiter ;

select 
    quantity,
    '7' as divided_by,
    divide_a_b(quantity, 7) as 'is'
from order_details;