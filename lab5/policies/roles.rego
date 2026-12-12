package elasticsearch.roles

import rego.v1

default allow := false

writer_valid if {
    input.role.cluster == []

    input.role.indices == [
        {
            "names": ["logs"],
            "privileges": ["create_doc"]
        }
    ]

    input.role.applications == []
    input.role.run_as == []
}

allow if {
    input.role_name == "writer"
    writer_valid
}

reader_valid if {
    input.role.cluster == []

    input.role.indices == [
        {
            "names": ["logs*"],
            "privileges": ["read"]
        }
    ]

    input.role.applications == []
    input.role.run_as == []
}

allow if {
    input.role_name == "reader"
    reader_valid
}


cluster_admin_valid if {
    input.role.cluster == ["monitor", "manage"]

    input.role.indices == []

    input.role.applications == []
    input.role.run_as == []
}

allow if {
    input.role_name == "cluster_admin"
    cluster_admin_valid
}

