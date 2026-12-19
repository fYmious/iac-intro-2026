package elasticsearch.authz_test

import data.elasticsearch.authz.allow


test_writer_valid if {
    allow with input as {"role": "writer", "method": "POST", "path": "/logs/_doc"}
}

test_writer_bulk_valid if {
    allow with input as {"role": "writer", "method": "POST", "path": "/logs/_bulk"}
}

test_writer_read_forbidden if {
    not allow with input as {"role": "writer", "method": "GET", "path": "/logs/_search"}
}

test_writer_other_index_forbidden if {
    not allow with input as {"role": "writer", "method": "POST", "path": "/other-index/_doc"}
}

test_writer_cluster_manage_forbidden if {
    not allow with input as {"role": "writer", "method": "PUT", "path": "/_cluster/settings"}
}


test_reader_valid if {
    allow with input as {"role": "reader", "method": "GET", "path": "/logs/_search"}
}

test_reader_backing_index_valid if {
    allow with input as {"role": "reader", "method": "GET", "path": "/logs-2026.12.19/_search"}
}

test_reader_write_forbidden if {
    not allow with input as {"role": "reader", "method": "POST", "path": "/logs/_doc"}
}

test_reader_all_indices_forbidden if {
    not allow with input as {"role": "reader", "method": "GET", "path": "/other-index/_search"}
}

test_reader_cluster_manage_forbidden if {
    not allow with input as {"role": "reader", "method": "PUT", "path": "/_cluster/settings"}
}


test_cluster_admin_valid if {
    allow with input as {"role": "cluster_admin", "method": "GET", "path": "/_cluster/health"}
}

test_cluster_admin_settings_valid if {
    allow with input as {"role": "cluster_admin", "method": "PUT", "path": "/_cluster/settings"}
}

test_cluster_admin_read_forbidden if {
    not allow with input as {"role": "cluster_admin", "method": "GET", "path": "/logs/_search"}
}

test_cluster_admin_write_forbidden if {
    not allow with input as {"role": "cluster_admin", "method": "POST", "path": "/logs/_doc"}
}
