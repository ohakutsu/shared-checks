package github_actions_workflow

test_fails_with_missing_pull_request_types if {
	cfg := parse_config("yaml", `
on:
  pull_request:
    types:
      - opened
`)
	count(deny_pull_request_types) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_extra_pull_request_types if {
	cfg := parse_config("yaml", `
on:
  pull_request:
    types:
      - opened
      - synchronize
      - reopened
      - ready_for_review
      - closed
`)
	count(deny_pull_request_types) == 0 with input as cfg with data.conftest.file as workflow_file
}

test_fails_with_scalar_pull_request_types if {
	cfg := parse_config("yaml", `
on:
  pull_request:
    types: opened
`)
	count(deny_pull_request_types) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_quoted_on_key if {
	cfg := parse_config("yaml", `
"on":
  pull_request:
    types:
      - opened
      - synchronize
      - reopened
      - ready_for_review
`)
	count(deny_pull_request_types) == 0 with input as cfg with data.conftest.file as workflow_file
}

test_fails_with_on_as_list if {
	cfg := parse_config("yaml", "on: [push, pull_request]")
	count(deny_pull_request_types) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_fails_with_on_as_string if {
	cfg := parse_config("yaml", "on: pull_request")
	count(deny_pull_request_types) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_without_pull_request_trigger if {
	cfg := parse_config("yaml", `
on:
  push:
    branches:
      - main
`)
	count(deny_pull_request_types) == 0 with input as cfg with data.conftest.file as workflow_file
}
