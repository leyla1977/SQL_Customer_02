-- Поиск товаров для пользователей с именем alexey (без учета регистра)
SELECT 
    o.product_name AS "Наименование товара",
    o.amount AS "Сумма",
    o.date AS "Дата заказа",
    c.name AS "Имя клиента",
    c.surname AS "Фамилия клиента"
FROM ORDERS o
JOIN CUSTOMERS c ON o.customer_id = c.id
WHERE LOWER(c.name) = 'alexey'
ORDER BY o.date DESC;