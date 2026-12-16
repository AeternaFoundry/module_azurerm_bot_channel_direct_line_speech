variable "bot_channel_direct_line_speeches" {
  description = <<EOT
Map of bot_channel_direct_line_speeches, attributes below
Required:
    - bot_name
    - location
    - resource_group_name
Optional:
    - cognitive_account_id
    - cognitive_service_access_key
    - cognitive_service_access_key_key_vault_id (with cognitive_service_access_key_key_vault_secret_name, reads cognitive_service_access_key from Key Vault instead)
    - cognitive_service_access_key_key_vault_secret_name (with cognitive_service_access_key_key_vault_id, reads cognitive_service_access_key from Key Vault instead)
    - cognitive_service_location
    - custom_speech_model_id
    - custom_voice_deployment_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    bot_name                                           = string
    location                                           = string
    resource_group_name                                = string
    cognitive_account_id                               = optional(string)
    cognitive_service_access_key                       = optional(string)
    cognitive_service_access_key_key_vault_id          = optional(string)
    cognitive_service_access_key_key_vault_secret_name = optional(string)
    cognitive_service_location                         = optional(string)
    custom_speech_model_id                             = optional(string)
    custom_voice_deployment_id                         = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        (v.cognitive_service_access_key_key_vault_id == null) == (v.cognitive_service_access_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both cognitive_service_access_key_key_vault_id and cognitive_service_access_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        (length(v.bot_name) >= 4 && length(v.bot_name) <= 42) && (can(regex("^[a-zA-Z0-9][a-zA-Z0-9_-]*$", v.bot_name)))
      )
    ])
    error_message = "all of: must be between 4 and 42 characters; must start with a letter or digit and may only contain alphanumeric characters, underscores and dashes"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        v.cognitive_service_access_key == null || (length(v.cognitive_service_access_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        v.cognitive_service_location == null || (length(trimspace(v.cognitive_service_location)) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        v.cognitive_account_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.cognitive_account_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        v.custom_speech_model_id == null || (length(v.custom_speech_model_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_direct_line_speeches : (
        v.custom_voice_deployment_id == null || (length(v.custom_voice_deployment_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

