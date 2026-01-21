{{
  config(
    materialized='view'
  )
}}

select
  id as id_cliente,
  status as status_cliente
from {{ source('public', 'raw_customers') }}
