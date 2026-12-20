package github_dependabot

dependabot_file := {"dir": "/repo/.github", "name": "dependabot.yml"}

valid_dependabot := parse_config("yaml", `
version: 2
updates:
  - package-ecosystem: github-actions
    directory: /
    cooldown:
      default-days: 7
`)

broken_dependabot := parse_config("yaml", `
version: 2
updates:
  - package-ecosystem: github-actions
    directory: /
`)

all_denials := union({deny_cooldown})

override(obj, key, value) := object.union(
	{k: v | some k, v in obj; k != key},
	{key: value},
)

test_succeeds_with_valid_dependabot if {
	count(all_denials) == 0 with input as valid_dependabot with data.conftest.file as dependabot_file
}

test_fails_with_broken_dependabot if {
	count(all_denials) == 1 with input as broken_dependabot with data.conftest.file as dependabot_file
}

test_fails_with_yaml_extension if {
	file := override(dependabot_file, "name", "dependabot.yaml")
	count(all_denials) == 1 with input as broken_dependabot with data.conftest.file as file
}

test_succeeds_with_other_file_name if {
	file := override(dependabot_file, "name", "labeler.yml")
	count(all_denials) == 0 with input as broken_dependabot with data.conftest.file as file
}

test_succeeds_with_file_outside_github if {
	file := override(dependabot_file, "dir", "/repo/config")
	count(all_denials) == 0 with input as broken_dependabot with data.conftest.file as file
}

test_succeeds_with_similarly_named_directory if {
	file := override(dependabot_file, "dir", "/repo/my.github")
	count(all_denials) == 0 with input as broken_dependabot with data.conftest.file as file
}
