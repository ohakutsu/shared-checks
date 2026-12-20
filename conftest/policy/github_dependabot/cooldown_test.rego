package github_dependabot

test_fails_with_missing_cooldown if {
	cfg := parse_config("yaml", `
updates:
  - package-ecosystem: npm
    directory: /
`)
	count(deny_cooldown) == 1 with input as cfg with data.conftest.file as dependabot_file
}

test_fails_with_short_default_days if {
	cfg := parse_config("yaml", `
updates:
  - package-ecosystem: npm
    directory: /
    cooldown:
      default-days: 3
`)
	count(deny_cooldown) == 1 with input as cfg with data.conftest.file as dependabot_file
}

test_fails_with_longer_default_days if {
	cfg := parse_config("yaml", `
updates:
  - package-ecosystem: npm
    directory: /
    cooldown:
      default-days: 14
`)
	count(deny_cooldown) == 1 with input as cfg with data.conftest.file as dependabot_file
}

test_fails_with_each_update_missing_cooldown if {
	cfg := parse_config("yaml", `
updates:
  - package-ecosystem: npm
    directory: /
    cooldown:
      default-days: 7
  - package-ecosystem: bundler
    directory: /
  - package-ecosystem: github-actions
    directory: /
`)
	count(deny_cooldown) == 2 with input as cfg with data.conftest.file as dependabot_file
}
