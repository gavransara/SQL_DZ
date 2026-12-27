
select 
    {{ kategorija_trajanja('trajanje_min') }} as kategorija_trajanja,
    count(delivery_id) as broj_dostava,
    sum(order_value) as ukupna_vrednost,
    avg(order_value) as prosecna_vrednost
from {{ ref('fact_dostave') }}
group by 1