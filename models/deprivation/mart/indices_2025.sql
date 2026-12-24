{# 指標の一覧。種類は配布元の列の名前から決める #}

select distinct
    index_id,
    name,
    case
        when index_id = 'imd' then 'overall'
        when contains(name, 'Sub-domain') then 'subdomain'
        when contains(name, 'Affecting') then 'supplementary'
        else 'domain'
    end as index_type
from {{ ref('stg_deprivation_2025') }}
order by index_id
