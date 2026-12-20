package github_actions_workflow

deny_shell contains msg if {
	is_workflow
	object.get(input, ["defaults", "run", "shell"], "") != "bash"
	msg := "defaults.run.shell には bash を指定してください"
}
