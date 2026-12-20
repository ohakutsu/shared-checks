package github_actions_workflow

deny_permissions contains msg if {
	is_workflow
	not input.permissions
	msg := "permissions を設定してください"
}
