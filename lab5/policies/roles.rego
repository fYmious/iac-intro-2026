package elasticsearch.authz

import rego.v1

default allow := false

allow if {
    input.role == "writer"
    input.method == "POST"
    regex.match(`^/logs(/_doc|/_bulk)?/?$`, input.path)
}

allow if {
    input.role == "reader"
    input.method == "GET"
    regex.match(`^/logs[^/]*/_search/?$`, input.path)
}

allow if {
    input.role == "cluster_admin"
    input.method in {"GET", "PUT"}
    startswith(input.path, "/_cluster/")
}
