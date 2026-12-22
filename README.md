# shared-checks

ohakutsu のリポジトリで共通に使うチェックを、[reusable workflow](https://docs.github.com/en/actions/sharing-automations/reusing-workflows) として管理するリポジトリ。

## Workflows

[`reusable-shared-checks.yml`](.github/workflows/reusable-shared-checks.yml) に、共通のチェックをジョブとしてまとめている。チェックを足すときはこのファイルにジョブを追加するので、呼び出す側の workflow は変えずに済む。

| ジョブ | チェック内容 |
| --- | --- |
| `conftest` | [conftest](https://www.conftest.dev/) で `.github/` 配下のファイルを [`conftest/policy/`](conftest/policy) のポリシーで検査する |
| `pinact` | [pinact](https://github.com/suzuki-shunsuke/pinact) で action と reusable workflow がコミット SHA で固定され、バージョンのコメントが SHA と合っているかを検査する |
| `zizmor` | [zizmor](https://docs.zizmor.sh/) で GitHub Actions の workflow・action と Dependabot の設定のセキュリティ上の問題を検査する（persona は `pedantic`） |

## 使い方

呼び出す側のリポジトリに、次のような workflow を置く。`@` の後ろは、このリポジトリのコミット SHA で固定する。新しいチェックを取り込むには、この SHA を更新する（Renovate が自動で更新 PR を作る）。

```yaml
name: Shared checks

# 略

jobs:
  shared-checks:
    uses: ohakutsu/shared-checks/.github/workflows/reusable-shared-checks.yml@<commit-sha> # main
```

`conftest` の `paths` ポリシー（`on.<event>.paths` に workflow ファイル自身を含めるか）から外したい workflow は、`.conftest/data.yaml` に書く。

```yaml
ignore:
  paths:
    - release.yml
```
