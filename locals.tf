locals {

  #default phare_alert_rules for the pagerduty integration
  default_pagerduty = {
    url_api = "https://events.pagerduty.com/v2/enqueue"
    alert_rules = {
      "incident-created" = {
        event = "uptime.incident.created"
        scope = "project"
        rate_limit = 5
        event_settings_json = jsonencode({
          type = "all"
        })
        integration_settings_json = jsonencode({
          schema = jsonencode({
            routing_key  = var.pagerduty_values.routing_key
            event_action = "trigger"
            dedup_key    = var.pagerduty_values.dedup_key
            payload = {
              # LIMITATION, given up on: can't put the failing service name/URL in
              # this title. {{ monitor.* }} doesn't exist on uptime.incident.created
              summary  = "Ping failing in ${var.pagerduty_values.environment}: {{ incident.title }}"
              source   = "{{ incident.slug }}"
              severity = var.pagerduty_values.is_prod ? "critical" : "warning"
              custom_details = {
                incident_status = "{{ incident.status }}"
                incident_impact = "{{ incident.impact }}"
                affected_monitors = {
                  "$each" = "affected_monitors"
                  "$item" = {
                    id      = "{{ item.id }}"
                    name    = "{{ item.name }}"
                    status  = "{{ item.status }}"
                    request = "{{ item.request }}"
                  }
                }
              }
            }
          })
        })
      },
      "incident-recovered" = {
        event = "uptime.incident.recovered"
        scope = "project"
        rate_limit = 5
        event_settings_json = jsonencode({
          type = "all"
        })
        integration_settings_json = jsonencode({
          schema = jsonencode({
            routing_key  = var.pagerduty_values.routing_key
            event_action = "resolve"
            dedup_key    = var.pagerduty_values.dedup_key
          })
        })
      }
    }
  }

}
