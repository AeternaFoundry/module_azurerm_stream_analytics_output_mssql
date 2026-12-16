variable "stream_analytics_output_mssqls" {
  description = <<EOT
Map of stream_analytics_output_mssqls, attributes below
Required:
    - database
    - name
    - resource_group_name
    - server
    - stream_analytics_job_name
    - table
Optional:
    - authentication_mode
    - max_batch_count
    - max_writer_count
    - password
    - password_key_vault_id (with password_key_vault_secret_name, reads password from Key Vault instead)
    - password_key_vault_secret_name (with password_key_vault_id, reads password from Key Vault instead)
    - user
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    database                       = string
    name                           = string
    resource_group_name            = string
    server                         = string
    stream_analytics_job_name      = string
    table                          = string
    authentication_mode            = optional(string)
    max_batch_count                = optional(number)
    max_writer_count               = optional(number)
    password                       = optional(string)
    password_key_vault_id          = optional(string)
    password_key_vault_secret_name = optional(string)
    user                           = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        (v.password_key_vault_id == null) == (v.password_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both password_key_vault_id and password_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        length(v.stream_analytics_job_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        length(v.resource_group_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        length(v.server) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        length(v.database) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        length(v.table) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        v.user == null || (length(v.user) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        v.password == null || (length(v.password) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        v.max_batch_count == null || (v.max_batch_count >= 1 && v.max_batch_count <= 1073741824)
      )
    ])
    error_message = "must be between 1 and 1073741824"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        v.max_writer_count == null || (v.max_writer_count >= 0 && v.max_writer_count <= 1)
      )
    ])
    error_message = "must be between 0 and 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_output_mssqls : (
        v.authentication_mode == null || (contains(["Msi", "ConnectionString"], v.authentication_mode))
      )
    ])
    error_message = "must be one of: \"Msi\", \"ConnectionString\""
  }
}

