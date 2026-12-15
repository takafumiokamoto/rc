---
name: retire-config
description: この dotfiles リポジトリでツールやアプリの設定を retire（引退・削除・アーカイブ）するときに使う。「〜の config は retire で」「〜を retire して」「〜をアーカイブして削除して」と頼まれたときに起動する。復元用パッチ archive/<name>.patch を作成してから本体と関連参照を削除する。
argument-hint: "<name>"
---

# 設定の retire

引数: `$ARGUMENTS`

対象ツール・アプリの設定を、復元可能な `archive/<name>.patch` に退避してから削除する。

## ルール

- **既存の `archive/*.patch` は削除しない**: 明示的な削除指示がない限り残す。対象がすでに `archive/<name>.patch` として退避済みで `dotfiles/` や設定ファイルに参照が残っていない場合は retire 済みとみなし、その旨を報告する。
- **復元用パッチとして保存する**: 削除差分を反転したパッチ（適用すると元に戻る差分、`git diff -R` 相当）を `archive/<name>.patch` に出力する。
- **関連変更をすべて 1 つのパッチに含める**:
  - `dotfiles/<name>/` 配下の設定ファイル
  - `dotfiles/mise/config.toml`（`[tools]`, `[dotfiles]` 等）
  - `dotfiles/mise/conf.d/*.toml`、`pkgs/macos/Brewfile`、シェル設定など、そのツールに紐づく記述
- **ヘッダ形式**: 先頭に日付と復元コマンドを記載し、空行を 1 行入れる。

```text
# Archived: YYYY-MM-DD
# Restore: git apply --3way archive/<name>.patch

<git diff output>
```

## 手順

1. 対象の設定ファイルとリポジトリ内の関連参照をすべて洗い出す。
2. すでに `archive/<name>.patch` が存在し参照が残っていない場合は、削除せず retire 済みであることを伝える。
3. 対象ファイルと関連参照を削除・更新する。
4. 削除差分を反転したパッチをヘッダ付きで `archive/<name>.patch` に保存する。
5. `git apply --check archive/<name>.patch` 等で復元用パッチとして成立していることを確認する。

補足: `.gitattributes`（`archive/*.patch -text linguist-generated`）と `.ignore`（`archive/`）は設定済み。
