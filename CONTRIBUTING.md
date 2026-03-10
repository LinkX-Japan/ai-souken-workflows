# 貢献ガイド

[AI総合研究所](https://ai-souken.com/) のワークフローリポジトリへの貢献を歓迎します！

## 貢献の方法

1. このリポジトリをフォーク
2. フィーチャーブランチを作成 (`git checkout -b feature/my-new-skill`)
3. 変更をコミット (`git commit -m 'Add: 新しいスキルの追加'`)
4. ブランチをプッシュ (`git push origin feature/my-new-skill`)
5. Pull Request を作成

## 追加コンテンツの構成

### Agent Skills

```
claudecode/skills/スキル名/
├── SKILL.md              # スキル定義（必須）
├── templates/            # テンプレート（任意）
└── examples/             # 使用例（任意）
```

### ガイド

```
claudecode/guides/カテゴリ/
├── ガイド名.md            # 本文（必須）
└── images/               # 画像（任意）
```

### スクリプト

```
claudecode/scripts/スクリプト名/
├── README.md             # 説明・使い方（必須）
└── スクリプトファイル       # 実行ファイル（必須）
```

## マージ基準

- 動作すること
- README または説明があること
- 日本語の内容が含まれていること
- 明らかに有害でないこと

## ライセンス

貢献いただいたコンテンツは [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) ライセンスの下で公開されます。PRを提出することで、このライセンスに同意したものとみなされます。

## 質問・相談

GitHub Issues でお気軽にどうぞ。
