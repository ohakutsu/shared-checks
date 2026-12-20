package github_actions_workflow

# 再利用可能ワークフローの呼び出しは timeout-minutes を指定できない
deny_timeout_minutes contains msg if {
	is_workflow
	some name, job in input.jobs
	not job.uses
	not job["timeout-minutes"]
	msg := sprintf("jobs.%s.timeout-minutes を設定してください（値がわからないときは 5 を設定してください）", [name])
}
