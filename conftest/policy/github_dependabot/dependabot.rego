# METADATA
# description: Dependabot の設定ファイル向けポリシー
# entrypoint: true
package github_dependabot

is_dependabot if {
	endswith(data.conftest.file.dir, "/.github")
	data.conftest.file.name in {"dependabot.yml", "dependabot.yaml"}
}
