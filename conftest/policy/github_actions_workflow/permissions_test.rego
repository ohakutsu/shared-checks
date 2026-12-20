package github_actions_workflow

test_fails_with_missing_permissions if {
	cfg := parse_config("yaml", "name: Test")
	count(deny_permissions) == 1 with input as cfg with data.conftest.file as workflow_file
}

# permissions: {} は「権限を与えない」という意図的な設定
test_succeeds_with_empty_permissions if {
	cfg := parse_config("yaml", "permissions: {}")
	count(deny_permissions) == 0 with input as cfg with data.conftest.file as workflow_file
}
