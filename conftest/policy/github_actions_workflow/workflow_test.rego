package github_actions_workflow

workflow_file := {"dir": "/repo/.github/workflows", "name": "test.yml"}

valid_workflow := parse_config("yaml", `
on:
  pull_request:
    types:
      - opened
      - synchronize
      - reopened
      - ready_for_review
permissions:
  contents: read
concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
defaults:
  run:
    shell: bash
jobs:
  build:
    timeout-minutes: 5
`)

broken_workflow := parse_config("yaml", `
jobs:
  build: {}
`)

all_denials := union({
	deny_pull_request_types,
	deny_permissions,
	deny_concurrency,
	deny_timeout_minutes,
	deny_shell,
	deny_paths,
})

override(obj, key, value) := object.union(
	{k: v | some k, v in obj; k != key},
	{key: value},
)

test_succeeds_with_valid_workflow if {
	count(all_denials) == 0 with input as valid_workflow with data.conftest.file as workflow_file
}

test_fails_with_workflow_without_on if {
	count(all_denials) == 4 with input as broken_workflow with data.conftest.file as workflow_file
}

test_fails_with_yaml_extension if {
	file := override(workflow_file, "name", "test.yaml")
	count(all_denials) == 4 with input as broken_workflow with data.conftest.file as file
}

test_succeeds_with_non_yaml_file if {
	file := override(workflow_file, "name", "README.md")
	count(all_denials) == 0 with input as broken_workflow with data.conftest.file as file
}

test_succeeds_with_file_outside_github_workflows if {
	file := override(workflow_file, "dir", "/repo/config")
	count(all_denials) == 0 with input as broken_workflow with data.conftest.file as file
}

test_succeeds_with_nested_directory if {
	file := override(workflow_file, "dir", "/repo/.github/workflows/nested")
	count(all_denials) == 0 with input as broken_workflow with data.conftest.file as file
}

test_succeeds_with_similarly_named_directory if {
	file := override(workflow_file, "dir", "/repo/my.github/workflows")
	count(all_denials) == 0 with input as broken_workflow with data.conftest.file as file
}
