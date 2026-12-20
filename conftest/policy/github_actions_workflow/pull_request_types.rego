package github_actions_workflow

required_pull_request_types := {"opened", "synchronize", "reopened", "ready_for_review"}

default pull_request_types := []

pull_request_types := object.get(triggers, ["pull_request", "types"], []) if {
	is_object(triggers)
}

triggers_on_pull_request if {
	is_object(triggers)
	"pull_request" in object.keys(triggers)
}

triggers_on_pull_request if {
	triggers == "pull_request"
}

triggers_on_pull_request if {
	is_array(triggers)
	"pull_request" in triggers
}

deny_pull_request_types contains msg if {
	is_workflow
	triggers_on_pull_request
	missing := required_pull_request_types - {t | some t in pull_request_types}
	count(missing) > 0
	msg := sprintf("on.pull_request.types に %v を設定してください", [sort(missing)])
}
