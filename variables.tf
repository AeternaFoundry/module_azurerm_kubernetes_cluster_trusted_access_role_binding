variable "kubernetes_cluster_trusted_access_role_bindings" {
  description = <<EOT
Map of kubernetes_cluster_trusted_access_role_bindings, attributes below
Required:
    - kubernetes_cluster_id
    - name
    - roles
    - source_resource_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    kubernetes_cluster_id = string
    name                  = string
    roles                 = list(string)
    source_resource_id    = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
}

