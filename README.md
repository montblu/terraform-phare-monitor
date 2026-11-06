<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3.0 |
| <a name="requirement_phare"></a> [phare](#requirement\_phare) | >=1.0.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_phare"></a> [phare](#provider\_phare) | 1.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [phare_alert_rule.webhook_events](https://registry.terraform.io/providers/phare/phare/latest/docs/resources/alert_rule) | resource |
| [phare_integration_outgoing_webhook.outgoing_webhook](https://registry.terraform.io/providers/phare/phare/latest/docs/resources/integration_outgoing_webhook) | resource |
| [phare_project.this](https://registry.terraform.io/providers/phare/phare/latest/docs/resources/project) | resource |
| [phare_uptime_monitor_http.ping](https://registry.terraform.io/providers/phare/phare/latest/docs/resources/uptime_monitor_http) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_alert_rules"></a> [alert\_rules](#input\_alert\_rules) | Values used in the phare\_alert\_rule resources for integrations | <pre>object({<br/>    webhook = optional(map(object({<br/>      scope      = optional(string, "project")<br/>      rate_limit = optional(number, 5)<br/><br/>      event = string # Event Type to be created<br/><br/>      event_settings_json       = optional(string)<br/>      integration_settings_json = optional(string)<br/>    })))<br/>  })</pre> | <pre>{<br/>  "webhook": null<br/>}</pre> | no |
| <a name="input_integration_webhook"></a> [integration\_webhook](#input\_integration\_webhook) | Values used in the resource phare\_integration\_outgoing\_webhook. | <pre>object({<br/>    name = string<br/>    settings = object({<br/>      url    = string<br/>      secret = string<br/>    })<br/>  })</pre> | n/a | yes |
| <a name="input_pagerduty_values"></a> [pagerduty\_values](#input\_pagerduty\_values) | Values needed for the pagerduty integration webhook to use on the default alerts. | <pre>object({<br/>    routing_key = string<br/>    dedup_key   = string<br/>    environment = string<br/>    is_prod     = bool<br/>  })</pre> | <pre>{<br/>  "dedup_key": "",<br/>  "environment": "",<br/>  "is_prod": false,<br/>  "routing_key": ""<br/>}</pre> | no |
| <a name="input_project"></a> [project](#input\_project) | Values used in the resource phare\_project. | <pre>object({<br/>    settings = object({<br/>      use_incident_ai              = optional(bool, false)<br/>      use_incident_merging         = optional(bool, false)<br/>      incident_merging_time_window = optional(number, 60)<br/>    })<br/>  })</pre> | <pre>{<br/>  "settings": {}<br/>}</pre> | no |
| <a name="input_resource_name"></a> [resource\_name](#input\_resource\_name) | Resource name value used in the module. | `string` | n/a | yes |
| <a name="input_services_http_monitor"></a> [services\_http\_monitor](#input\_services\_http\_monitor) | List with values the services to be monitored in phare\_uptime\_monitor\_http. | `map(map(string))` | n/a | yes |
| <a name="input_uptime_monitor_http"></a> [uptime\_monitor\_http](#input\_uptime\_monitor\_http) | Values used in the resource phare\_uptime\_monitor. | <pre>object({<br/>    request = optional(object({<br/>      method           = optional(string, "GET") # Required value for the block, with predefined value<br/>      body             = optional(string)<br/>      follow_redirects = optional(bool, true)<br/>      headers = optional(list(object({<br/>        name  = string<br/>        value = string<br/>      })), [])<br/>      tls_skip_verify   = optional(bool, false)<br/>      user_agent_secret = optional(string)<br/><br/>    }), {})<br/>    interval               = optional(number, 900)   # Required value predefined <br/>    timeout                = optional(number, 30000) # Required value predefined <br/>    incident_confirmations = optional(number, 3)     # Required value predefined <br/>    recovery_confirmations = optional(number, 3)     # Required value predefined <br/>    region_threshold       = optional(number, 1)     # This value is not required by the resource, but an default value was provided<br/>    regions                = list(string)            # It's needed to defined this value<br/>    success_assertions = optional(object({<br/>      response_body = optional(list(object({<br/>        operator = string<br/>        value    = string<br/>      })), [])<br/>      response_header = optional(list(object({<br/>        operator = string<br/>        selector = string<br/>        value    = string<br/>      })), [])<br/>      status_code = optional(list(object({<br/>        operator = string<br/>        value    = string<br/>      })), [])<br/>    }), {})<br/>  })</pre> | n/a | yes |
| <a name="input_users_list"></a> [users\_list](#input\_users\_list) | List with the team member IDs in Phare | `list(number)` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->