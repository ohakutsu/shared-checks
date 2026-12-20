package github_actions_workflow

deny_concurrency contains msg if {
	is_workflow
	not input.concurrency
	msg := "concurrency を設定してください"
}
