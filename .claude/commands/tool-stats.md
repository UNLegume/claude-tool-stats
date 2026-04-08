---
description: "Claude Codeのツール別トークン消費量を分析・表示します"
---

以下のコマンドをBashツールで実行して、結果をそのままユーザーに表示してください:

```bash
python3 /Users/nagata.nobuhiro/Github/claude-tool-stats/plugin/claude-tool-stats $ARGUMENTS
```

引数が指定されていない場合はオプションなしで実行してください。

利用可能なオプション:
- `--top N`: 各期間で上位N件のみ表示（デフォルト: 10）
- `--project KEYWORD`: プロジェクトパスでフィルタ
- `--no-cache`: キャッシュを無視して再解析
- `--no-color`: カラー無効化
