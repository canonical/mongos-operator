# Copyright 2026 Canonical Ltd.
# See LICENSE file for licensing details.

output "application" {
  description = "Object representing the deployed mongos application."
  value       = juju_application.mongos
}

output "offers" {
  description = "Map of all offers exposed by the single charm."
  value       = {}
}

output "provides" {
  description = "Map of all \"provides\" endpoints"
  value       = {}
}

# Required integration endpoints
output "requires" {
  description = "Map of all \"requires\" endpoints"
  value = {
    client_certificates = {
      kind     = "endpoint"
      name     = juju_application.mongos.name
      endpoint = "client-certificates"
    }
    cluster = {
      kind     = "endpoint"
      name     = juju_application.mongos.name
      endpoint = "cluster"
    }
    etcd = {
      kind     = "endpoint"
      name     = juju_application.mongos.name
      endpoint = "etcd"
    }
    ldap = {
      kind     = "endpoint"
      name     = juju_application.mongos.name
      endpoint = "ldap"
    }
    ldap_certificate_transfer = {
      kind     = "endpoint"
      name     = juju_application.mongos.name
      endpoint = "ldap-certificate-transfer"
    }
    mongos_proxy = {
      kind     = "endpoint"
      name     = juju_application.mongos.name
      endpoint = "mongos_proxy"
    }
    oauth = {
      kind     = "endpoint"
      name     = juju_application.mongos.name
      endpoint = "oauth"
    }
    oauth_certificate_transfer = {
      kind     = "endpoint"
      name     = juju_application.mongos.name
      endpoint = "oauth-certificate-transfer"
    }
    peer_certificates = {
      kind     = "endpoint"
      name     = juju_application.mongos.name
      endpoint = "peer-certificates"
    }
  }
}
