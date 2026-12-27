{% set samo_skupi_paketi = true %}

select
    pickup_zona_key as zona_key,
    count(delivery_id) as broj_dostava,
    avg(order_value) as prosecna_vrednost_dostave,
    avg(trajanje_min) as prosecno_trajanje_min
from {{ ref('fact_dostave') }}
{% if samo_skupi_paketi %}
where order_value > 1000
{% endif %}
group by 1