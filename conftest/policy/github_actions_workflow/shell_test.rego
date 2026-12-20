package github_actions_workflow

test_fails_with_non_bash_shell if {
	cfg := parse_config("yaml", `
defaults:
  run:
    shell: sh
`)
	count(deny_shell) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_fails_with_missing_defaults if {
	cfg := parse_config("yaml", "name: Test")
	count(deny_shell) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_bash_shell if {
	cfg := parse_config("yaml", `
defaults:
  run:
    shell: bash
`)
	count(deny_shell) == 0 with input as cfg with data.conftest.file as workflow_file
}
