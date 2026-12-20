package github_actions_workflow

test_fails_with_paths_without_workflow_file if {
	cfg := parse_config("yaml", `
on:
  pull_request:
    paths:
      - src/**
`)
	count(deny_paths) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_fails_with_each_event_missing_workflow_file if {
	cfg := parse_config("yaml", `
on:
  push:
    paths:
      - src/**
  pull_request:
    paths:
      - src/**
`)
	count(deny_paths) == 2 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_paths_including_workflow_file if {
	cfg := parse_config("yaml", `
on:
  pull_request:
    paths:
      - src/**
      - .github/workflows/test.yml
`)
	count(deny_paths) == 0 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_glob_matching_workflow_file if {
	cfg := parse_config("yaml", `
on:
  push:
    paths:
      - .github/**
`)
	count(deny_paths) == 0 with input as cfg with data.conftest.file as workflow_file
}

test_fails_with_glob_not_matching_workflow_file if {
	cfg := parse_config("yaml", `
on:
  push:
    paths:
      - .github/workflows/other.yml
`)
	count(deny_paths) == 1 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_without_paths if {
	cfg := parse_config("yaml", `
on:
  pull_request:
    types:
      - opened
`)
	count(deny_paths) == 0 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_event_without_config if {
	cfg := parse_config("yaml", `
on:
  workflow_dispatch:
`)
	count(deny_paths) == 0 with input as cfg with data.conftest.file as workflow_file
}

test_succeeds_with_ignored_workflow_file if {
	cfg := parse_config("yaml", `
on:
  push:
    paths:
      - src/**
`)
	count(deny_paths) == 0 with input as cfg
		with data.conftest.file as workflow_file
		with data.ignore.paths as ["test.yml"]
}

test_fails_with_other_workflow_file_ignored if {
	cfg := parse_config("yaml", `
on:
  push:
    paths:
      - src/**
`)
	count(deny_paths) == 1 with input as cfg
		with data.conftest.file as workflow_file
		with data.ignore.paths as ["other.yml"]
}
