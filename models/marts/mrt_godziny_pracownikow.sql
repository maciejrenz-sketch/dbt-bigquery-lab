{{ config(materialized='table') }}

select
    p.imie,
    p.nazwisko,
    cast(round(sum(t.godziny)) as int64) as suma_godzin
from {{ ref('trf_pracownicy') }} as p
left join {{ ref('tfr_transakcje') }} as t
    on p.pracownik_id = t.pracownik_id
group by p.pracownik_id, p.imie, p.nazwisko
order by suma_godzin desc