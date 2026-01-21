{{
  config(
    materialized='view'
  )
}}

select
  id as id_transaccion,
  customer_id as id_cliente,
  amount
from {{ source('public', 'raw_sales') }}
where customer_id is not null
