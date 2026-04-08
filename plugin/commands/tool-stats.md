---
description: "Claude Codeのツール使用頻度を分析・表示します"
---

以下のコマンドをBashツールで実行して、結果をそのままユーザーに表示してください:

```bash
claude-tool-stats $ARGUMENTS
```

`claude-tool-stats` コマンドがPATHに見つからない場合は、以下を試してください:

```bash
~/.claude/bin/claude-tool-stats $ARGUMENTS
```

利用可能なオプション:
- `--days N`: 直近N日間に絞り込み
- `--project KEYWORD`: プロジェクトパスでフィルタ
- `--top N`: 上位N件のみ表示
- `--recommend N`: 常時ロード推奨数（デフォルト: 5）
- `--no-color`: カラー無効化

引数が指定されていない場合はオプションなしで実行してください。
