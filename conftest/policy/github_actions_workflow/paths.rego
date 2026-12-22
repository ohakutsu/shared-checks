package github_actions_workflow

workflow_path := concat("/", [".github/workflows", data.conftest.file.name])

is_ignored if data.conftest.file.name in data.ignore.paths

deny_paths contains msg if {
	is_workflow
	not is_ignored
	is_object(triggers)
	some event, trigger in triggers
	paths := object.get(trigger, "paths", null)
	is_array(paths)
	not glob_match_any(paths, workflow_path)
	msg := $"on.{event}.paths に {workflow_path} を含めてください"
}

glob_match_any(patterns, path) if {
	some pattern in patterns
	glob.match(pattern, ["/"], path)
}
