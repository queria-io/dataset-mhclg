{# 1 行が 1 小地域、列が指標ごとの点数・順位・十分位と人口の CSV。取得したままの形 #}

select * from read_csv('data/deprivation_2025.csv', header = true, all_varchar = true)
