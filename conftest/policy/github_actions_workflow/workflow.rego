# METADATA
# description: GitHub Actions のワークフローファイル向けポリシー
# entrypoint: true
package github_actions_workflow

is_workflow if {
	endswith(data.conftest.file.dir, "/.github/workflows")
	is_yaml(data.conftest.file.name)
}

is_yaml(name) if endswith(name, ".yml")

is_yaml(name) if endswith(name, ".yaml")

# `on:` は YAML 1.1 の真偽値として解釈されるためキーが "true" になる
triggers := object.get(input, "true", object.get(input, "on", {}))
