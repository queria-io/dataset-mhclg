{# 点数・順位・十分位の列を、1 行が 1 小地域の 1 指標の形にする。
   列の名前は「指標の名前 Score／Rank／Decile（説明）」の形。長い名前は配布元で途中で切れている #}

with cells as (
    unpivot {{ ref('raw_deprivation_2025') }}
    on columns(lambda c: regexp_matches(c, ' (Score|Rank|Decile)\b'))
    into name heading value cell
),

named as (
    select
        "LSOA code (2021)" as lsoa_code,
        regexp_extract(heading, '^(.*?) (Score|Rank|Decile)\b', ['name', 'measure']) as h,
        cast(replace(cell, ',', '') as double) as value
    from cells
)

select
    lsoa_code,
    -- 略称のある指標は略称（imd・idaci・idaopi）、ほかは名前を ID にする
    coalesce(
        nullif(lower(regexp_extract(h.name, '\(([A-Z]+)\)', 1)), ''),
        trim(regexp_replace(lower(replace(h.name, ' Sub-domain', '')), '[^a-z0-9]+', '_', 'g'), '_')
    ) as index_id,
    h.name as name,
    max(value) filter (h.measure = 'Score') as score,
    cast(max(value) filter (h.measure = 'Rank') as integer) as rank,
    cast(max(value) filter (h.measure = 'Decile') as integer) as decile
from named
group by all
