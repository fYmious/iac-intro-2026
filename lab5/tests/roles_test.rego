
package elasticsearch.roles_test

import rego.v1

test_writer_valid if {
    data.elasticsearch.roles.allow with input as {
        "role_name": "writer",
        "role": {
            "cluster": [],
            "indices": [
                {
                    "names": ["logs"],
                    "privileges": ["create_doc"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}

test_writer_read_forbidden if {
    not data.elasticsearch.roles.allow with input as {
        "role_name": "writer",
        "role": {
            "cluster": [],
            "indices": [
                {
                    "names": ["logs"],
                    "privileges": ["read"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}

test_writer_other_index_forbidden if {
    not data.elasticsearch.roles.allow with input as {
        "role_name": "writer",
        "role": {
            "cluster": [],
            "indices": [
                {
                    "names": ["*"],
                    "privileges": ["create_doc"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}

test_writer_cluster_manage_forbidden if {
    not data.elasticsearch.roles.allow with input as {
        "role_name": "writer",
        "role": {
            "cluster": ["manage"],
            "indices": [
                {
                    "names": ["logs"],
                    "privileges": ["create_doc"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}


test_reader_valid if {
    data.elasticsearch.roles.allow with input as {
        "role_name": "reader",
        "role": {
            "cluster": [],
            "indices": [
                {
                    "names": ["logs*"],
                    "privileges": ["read"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}

test_reader_write_forbidden if {
    not data.elasticsearch.roles.allow with input as {
        "role_name": "reader",
        "role": {
            "cluster": [],
            "indices": [
                {
                    "names": ["logs*"],
                    "privileges": ["write"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}

test_reader_all_indices_forbidden if {
    not data.elasticsearch.roles.allow with input as {
        "role_name": "reader",
        "role": {
            "cluster": [],
            "indices": [
                {
                    "names": ["*"],
                    "privileges": ["read"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}

test_reader_cluster_manage_forbidden if {
    not data.elasticsearch.roles.allow with input as {
        "role_name": "reader",
        "role": {
            "cluster": ["manage"],
            "indices": [
                {
                    "names": ["logs*"],
                    "privileges": ["read"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}

test_cluster_admin_valid if {
    data.elasticsearch.roles.allow with input as {
        "role_name": "cluster_admin",
        "role": {
            "cluster": ["monitor", "manage"],
            "indices": [],
            "applications": [],
            "run_as": []
        }
    }
}

test_cluster_admin_read_forbidden if {
    not data.elasticsearch.roles.allow with input as {
        "role_name": "cluster_admin",
        "role": {
            "cluster": ["monitor", "manage"],
            "indices": [
                {
                    "names": ["*"],
                    "privileges": ["read"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}

test_cluster_admin_write_forbidden if {
    not data.elasticsearch.roles.allow with input as {
        "role_name": "cluster_admin",
        "role": {
            "cluster": ["monitor", "manage"],
            "indices": [
                {
                    "names": ["*"],
                    "privileges": ["write"]
                }
            ],
            "applications": [],
            "run_as": []
        }
    }
}

