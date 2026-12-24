"""イングランドの貧困度指標（English Indices of Deprivation）2025 年版の CSV を取得する。

ファイルの URL は訂正版が出ると変わるので、gov.uk の Content API の添付の一覧から
「File 7」（すべての点数・順位・十分位・人口を 1 つにまとめた CSV）を探す。
"""

import json
from pathlib import Path

from shared.fetch import fetch, write_atomic

HEADERS = {"User-Agent": "dataset-mhclg"}
RELEASE = "https://www.gov.uk/api/content/government/statistics/english-indices-of-deprivation-2025"


def fetch_all(out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    attachments = json.loads(fetch(RELEASE, headers=HEADERS))["details"]["attachments"]
    urls = [a["url"] for a in attachments if a["title"].startswith("File 7:")]
    if len(urls) != 1:
        raise RuntimeError(f"File 7 の CSV が 1 つに決まらない: {urls}")
    write_atomic(out / "deprivation_2025.csv", fetch(urls[0], headers=HEADERS))
