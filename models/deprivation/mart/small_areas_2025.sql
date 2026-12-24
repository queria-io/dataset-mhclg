{# 小地域の一覧 #}

select
    *,
    'https://www.gov.uk/government/statistics/english-indices-of-deprivation-2025' as source_url
from {{ ref('stg_small_areas_2025') }}
order by local_authority_code, lsoa_code
