variable "resource_name" {
  description = "Resource name value used in the module."
  type        = string
}

variable "users_list" {
  description = "List with the team member IDs in Phare"
  type        = list(number)
}


variable "services_http_monitor" {
  description = "List with values the services to be monitored in phare_uptime_monitor_http."
  type        = map(map(string))
}

variable "project" {
  description = "Values used in the resource phare_project."
  type = object({
    settings = object({
      use_incident_ai              = optional(bool, false)
      use_incident_merging         = optional(bool, false)
      incident_merging_time_window = optional(number, 60)
    })
  })
  default = {
    settings = {}
  }
}

variable "uptime_monitor_http" {
  description = "Values used in the resource phare_uptime_monitor."
  type = object({
    request = optional(object({
      method           = optional(string, "GET") # Required value for the block, with predefined value
      body             = optional(string)
      follow_redirects = optional(bool, true)
      headers = optional(list(object({
        name  = string
        value = string
      })), [])
      tls_skip_verify   = optional(bool, false)
      user_agent_secret = optional(string)

    }), {})
    interval               = optional(number, 900)   # Required value predefined 
    timeout                = optional(number, 30000) # Required value predefined 
    incident_confirmations = optional(number, 3)     # Required value predefined 
    recovery_confirmations = optional(number, 3)     # Required value predefined 
    region_threshold       = optional(number, 1)     # This value is not required by the resource, but an default value was provided
    regions                = list(string)            # It's needed to defined this value
    success_assertions = optional(object({
      response_body = optional(list(object({
        operator = string
        value    = string
      })), [])
      response_header = optional(list(object({
        operator = string
        selector = string
        value    = string
      })), [])
      status_code = optional(list(object({
        operator = string
        value    = string
      })), [])
    }), {})
  })
}

variable "alert_rules" {
  description = "Values used in the phare_alert_rule resources for integrations"
  type = object({
    webhook = optional(map(object({
      scope      = optional(string, "project")
      rate_limit = optional(number, 5)

      event = string # Event Type to be created

      event_settings_json       = optional(string)
      integration_settings_json = optional(string)
    })))
  })
  default = {
    webhook = null
  }
}

variable "integration_webhook" {
  description = "Values used in the resource phare_integration_outgoing_webhook."
  type = object({
    name = string
    settings = object({
      url    = string
      secret = string
    })
  })
}

variable "pagerduty_values" {
  description = "Values needed for the pagerduty integration webhook to use on the default alerts."
  type = object({
    routing_key = string
    dedup_key   = string
    environment = string
    is_prod     = bool
  })
  default = {
    routing_key = ""
    dedup_key   = ""
    environment = ""
    is_prod     = false
  }
}
