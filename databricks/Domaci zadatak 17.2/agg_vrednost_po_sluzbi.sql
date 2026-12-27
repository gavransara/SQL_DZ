{% set zone = ['1', '2', '3'] %}

select
    dks.naziv,
    count(fd.delivery_id) as broj_dostava,
    sum(fd.delivery_fee) as ukupan_delivery_fee
{% for zona in zone %}
    ,sum(case when fd.dropoff_zona_key = {{zona}} then 1 else 0 end) as zona_{{zona}}
{% endfor %}
from {{ ref('fact_dostave') }} fd left join {{ ref('dim_kurirska_sluzba') }} dks 
    on fd.sluzba_key = dks.sluzba_key
group by 1