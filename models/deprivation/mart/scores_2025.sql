{# 小地域×指標 #}

select
    index_id,
    lsoa_code,
    score,
    rank,
    decile,
    'https://www.gov.uk/government/statistics/english-indices-of-deprivation-2025' as source_url
from {{ ref('stg_deprivation_2025') }}
order by index_id, lsoa_code
