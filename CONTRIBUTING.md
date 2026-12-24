# ビルドと更新

データセットの概要は [README.md](README.md) にあります。ここにはこのリポジトリでデータセットをビルド・更新する手順を書きます。

```bash
git clone https://github.com/queria-io/dataset-shared.git shared  # 更新は git -C shared pull
uv sync
scripts/build.sh   # fdl checkout → python main.py → fdl commit
```

gov.uk の公表ページの添付から「File 7」の CSV を探して取得します。訂正版が出ると URL が変わるので、3 か月に 1 回取り直します。

貧困度指標は数年に一度作り直され、版をまたいで値を比べられません。次の版は `_2025` と別の表にします。
