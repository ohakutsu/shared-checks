# AGENTS.md / CLAUDE.md

## ディレクトリ構成

- チェックに使う設定ファイルやコードは、ツール名のディレクトリの下に置く（例: `conftest/policy/`）

## 命名規則

- 他のリポジトリから呼ぶ reusable workflow（`on: workflow_call`）は、次の 3 つを `reusable-<name>` でそろえる
  - ファイル名: `reusable-<name>.yml`
  - `name:`: `reusable-<name>`
  - `concurrency.group`: `${{ github.workflow }}-reusable-<name>-${{ github.ref }}`
