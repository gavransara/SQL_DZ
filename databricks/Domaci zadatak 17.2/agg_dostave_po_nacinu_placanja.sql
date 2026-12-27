{{config(materialized = 'view')}}

select
    payment_type,
    count(delivery_id) as broj_dostava,
    sum(order_value) as ukupna_vrednost,
    avg(order_value) as prosecna_vrednost_dostave,
    round(count(delivery_id) * 100 / (select count(delivery_id) from {{ ref('fact_dostave') }}), 2) as procenat_u_ukupnom_broju
from {{ ref('fact_dostave') }}
group by 1