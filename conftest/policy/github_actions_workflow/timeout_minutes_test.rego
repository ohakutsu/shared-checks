package github_actions_workflow

test_fails_with_missing_timeout_minutes if {
	cfg := parse_config("yaml", `
jobs:
  build:
    runs-on: ubuntu-latest
`)
	count(deny_timeout_minutes) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_timeout_minutes if {
	cfg := parse_config("yaml", `
jobs:
  build:
    timeout-minutes: 5
`)
	count(deny_timeout_minutes) == 0 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_reusable_workflow_job if {
	cfg := parse_config("yaml", `
jobs:
  call:
    uses: ./.github/workflows/test.yml
`)
	count(deny_timeout_minutes) == 0 with input as cfg with data.conftest.file as workflow_file
}
