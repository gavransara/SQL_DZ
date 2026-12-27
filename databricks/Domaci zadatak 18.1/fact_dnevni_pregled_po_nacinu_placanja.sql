{{ config(materialized='incremental', unique_key=['datum_key', 'payment_type'], incremental_strategy='merge') }}

select 
    datum_key,
    payment_type,
    count(delivery_id) as broj_dostava,
    sum(order_value) as ukupna_vrednost,
    avg(order_value) as prosecna_vrednost
FROM {{ ref('fact_dostave') }}

{% if is_incremental() %}
WHERE datum_key > (SELECT max(datum_key) - 2 FROM {{ this }})
{% endif %}

group by 1, 2