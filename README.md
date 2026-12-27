# 英国住宅・コミュニティ・地方自治省（MHCLG）の統計

イングランドの貧困度指標（English Indices of Deprivation）2025 年版を、33,755 の小地域（LSOA）ごとに持ちます。

| テーブル | 内容 |
| --- | --- |
| `deprivation.scores_2025` | 小地域×指標の点数・順位・十分位 |
| `deprivation.small_areas_2025` | 小地域の一覧（名前、自治体、人口） |
| `deprivation.indices_2025` | 16 指標の一覧 |

## 出典と利用条件

- 出典: Ministry of Housing, Communities and Local Government（https://www.gov.uk/government/statistics/english-indices-of-deprivation-2025）
- ライセンス: [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)。利用するときは次の文を示してください: Contains public sector information licensed under the Open Government Licence v3.0
- 横に並んだ指標を縦長の表に直しています。値は変えていません

## 読み方

- 順位と十分位は 1 が最も貧困です
- 点数を割合として読めるのは `income`・`employment`・`idaci`・`idaopi` だけです。ほかは順位か十分位を使ってください
- 対象はイングランドだけです。2019 年版より前とは作り方と小地域の区分が違うので、差を変化とみなせません

## 使い方

最も貧困な 10% の小地域に住む人の割合を自治体ごとに出す:

```sql
SELECT
  local_authority_name,
  sum(population) FILTER (WHERE decile = 1) / sum(population) AS share
FROM mhclg.deprivation.scores_2025
JOIN mhclg.deprivation.small_areas_2025 USING (lsoa_code)
WHERE index_id = 'imd'
GROUP BY ALL
ORDER BY share DESC NULLS LAST;
```

## ライセンス

このリポジトリのコードのライセンスは [MIT](LICENSE.md) です。データには適用されません。データの利用条件は、出典の説明を確認してください。
