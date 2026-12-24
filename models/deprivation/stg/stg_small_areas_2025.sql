{# 小地域の名前・自治体・人口 #}

select
    "LSOA code (2021)" as lsoa_code,
    "LSOA name (2021)" as lsoa_name,
    "Local Authority District code (2024)" as local_authority_code,
    "Local Authority District name (2024)" as local_authority_name,
    {% for column, name in [
        ('Total population: mid 2022', 'population'),
        ('Dependent Children aged 0-15: mid 2022', 'population_aged_0_to_15'),
        ('Older population aged 60 and over: mid 2022', 'population_aged_60_and_over'),
        ('Working age population 18-66 (for use with Employment Deprivation Domain): mid 2022', 'population_aged_18_to_66'),
    ] %}
    cast(replace("{{ column }}", ',', '') as integer) as {{ name }}{{ ',' if not loop.last }}
    {% endfor %}
from {{ ref('raw_deprivation_2025') }}
