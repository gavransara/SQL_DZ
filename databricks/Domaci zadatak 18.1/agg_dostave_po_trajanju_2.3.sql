
select 
    {{ kategorija_trajanja('trajanje_min') }} as kategorija_trajanja,
    count(delivery_id) as broj_dostava,
    sum(order_value) as ukupna_vrednost,
    avg(order_value) as prosecna_vrednost
from {{ ref('fact_dostave') }}
where order_value > {{ var('minimalna_vrednost') }}
group by 1

-- Vrednost prosledjena kroz --vars ima prioritet nad vrednoscu definisanom u dbt_project.yml
-- Ova promena vazi samo za trenutno izvrsavanje i ne menja vrednost definisanu u dbt_project.yml 