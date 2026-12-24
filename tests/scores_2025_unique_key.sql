-- 1 行が 1 小地域の 1 指標で、点数・順位・十分位がそろう
select index_id, lsoa_code, count(*) as n
from {{ ref('scores_2025') }}
group by all
having count(*) > 1 or bool_or(score is null or rank is null or decile is null)
