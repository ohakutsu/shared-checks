package github_dependabot

cooldown_default_days := 7

deny_cooldown contains msg if {
	is_dependabot
	some i, update in input.updates
	object.get(update, ["cooldown", "default-days"], null) != cooldown_default_days
	msg := sprintf("updates[%d].cooldown.default-days に %d を設定してください", [i, cooldown_default_days])
}
