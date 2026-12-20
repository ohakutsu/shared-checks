package github_actions_workflow

test_fails_with_missing_concurrency if {
	cfg := parse_config("yaml", "name: Test")
	count(deny_concurrency) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_concurrency if {
	cfg := parse_config("yaml", `
concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
`)
	count(deny_concurrency) == 0 with input as cfg with data.conftest.file as workflow_file
}
