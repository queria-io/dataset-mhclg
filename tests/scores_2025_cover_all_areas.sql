-- どの指標にも、すべての小地域の値がある
select index_id, count(*) as n
from {{ ref('scores_2025') }}
join {{ ref('small_areas_2025') }} using (lsoa_code)
group by all
having count(*) != (select count(*) from {{ ref('small_areas_2025') }})
