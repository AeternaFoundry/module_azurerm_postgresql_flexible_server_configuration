variable "postgresql_flexible_server_configurations" {
  description = <<EOT
Map of postgresql_flexible_server_configurations, attributes below
Required:
    - name
    - server_id
    - value
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name      = string
    server_id = string
    value     = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_configurations : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_configurations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.server_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.postgresql_flexible_server_configurations : (
        length(v.value) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

