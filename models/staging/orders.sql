-- models/staging/orders.sql

SELECT
    order_id as id_transaccion,
    customer_id as id_cliente,
    order_date,
    amount
FROM
   {{ ref('raw_orders') }}
WHERE
    order_date >= '2023-01-01'
