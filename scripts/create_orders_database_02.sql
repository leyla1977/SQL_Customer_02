-- Создание таблицы ORDERS
CREATE TABLE ORDERS (
    id BIGSERIAL PRIMARY KEY,
    date DATE NOT NULL DEFAULT CURRENT_DATE,
    customer_id BIGINT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    
    -- Внешний ключ на таблицу CUSTOMERS
    CONSTRAINT fk_orders_customers 
        FOREIGN KEY (customer_id) 
        REFERENCES CUSTOMERS(id)
        ON DELETE CASCADE
);