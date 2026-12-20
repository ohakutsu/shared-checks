# reusable-workflows

ohakutsu のリポジトリで共通に使うチェックを、[reusable workflow](https://docs.github.com/en/actions/sharing-automations/reusing-workflows) として管理するリポジトリです。

## Workflows

[`reusable-shared-checks.yml`](.github/workflows/reusable-shared-checks.yml) に、共通のチェックをジョブとしてまとめています。チェックを足すときはこのファイルにジョブを追加するので、呼び出す側の workflow は変えずに済みます。

| ジョブ | チェック内容 |
| --- | --- |
| `actionlint` | [actionlint](https://github.com/rhysd/actionlint) で GitHub Actions の workflow ファイルを検査する |

## 使い方

呼び出す側のリポジトリに、次のような workflow を置きます。`@` の後ろは、このリポジトリのコミット SHA で固定してください。新しいチェックを取り込むには、この SHA を更新します（Renovate が自動で更新 PR を作ります）。

```yaml
name: Shared checks

# 略

jobs:
  shared-checks:
    uses: ohakutsu/reusable-workflows/.github/workflows/reusable-shared-checks.yml@<commit-sha> # main
```

このリポジトリは private なので、Settings → Actions → General → Access で「Accessible from repositories owned by the user」を選ぶと、ほかのリポジトリから呼び出せます。
