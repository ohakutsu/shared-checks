# conftest ポリシー

## ディレクトリとパッケージ

- 検査対象ごとにディレクトリを分け、`package` はディレクトリ名と一致させる
  - 例: `github_actions_workflow/` → `package github_actions_workflow`
- 1ルール1ファイルとし、テストは同名 + `_test.rego` を隣に置く

## ルール

- ルール名は `deny_` プレフィックスにする（例: `deny_concurrency`）
- 検査対象の絞り込みはポリシー側で行う
  - conftest が `data.conftest.file.dir` / `data.conftest.file.name` に絶対パスで渡す

## テスト

- テストはポリシーと同じパッケージに書く
  - `_test` パッケージにすると `conftest verify -n <namespace>` がテストを拾えず 0 件で緑になる
- 名前は `test_fails_with_` / `test_succeeds_with_` で始め、期待する結果が読み取れるようにする
- アサーションは `count(deny_x) == N` と書く
  - 素の `deny_x` は空集合も truthy なため必ず通ってしまう
- フィクスチャは `parse_config("yaml", ...)` で実 YAML から組み立てる
