resource "phare_project" "this" {
  name    = var.resource_name
  members = var.users_list

  settings {
    use_incident_ai      = var.project.settings.use_incident_ai
    use_incident_merging = var.project.settings.use_incident_merging
    # API still returns its default here regardless of use_incident_merging.
    incident_merging_time_window = var.project.settings.incident_merging_time_window
  }
}

resource "phare_uptime_monitor_http" "ping" {
  for_each = var.services_http_monitor

  project_scope = phare_project.this.slug
  name          = "${var.resource_name}-${each.key}"

  request {
    method           = var.uptime_monitor_http.request.method
    url              = each.value.uri
    body             = var.uptime_monitor_http.request.body
    follow_redirects = var.uptime_monitor_http.request.follow_redirects
    dynamic "headers" {
      for_each = var.uptime_monitor_http.request.headers
      content {
        name  = headers.value["name"]
        value = headers.value["value"]
      }
    }
    tls_skip_verify   = var.uptime_monitor_http.request.tls_skip_verify
    user_agent_secret = var.uptime_monitor_http.request.user_agent_secret
  }

  interval               = var.uptime_monitor_http.interval
  timeout                = var.uptime_monitor_http.timeout
  incident_confirmations = var.uptime_monitor_http.incident_confirmations
  recovery_confirmations = var.uptime_monitor_http.recovery_confirmations
  region_threshold       = var.uptime_monitor_http.region_threshold
  regions                = var.uptime_monitor_http.regions

  success_assertions {
    dynamic "response_body" {
      for_each = var.uptime_monitor_http.success_assertions.response_body
      content {
        operator = response_body.value["operator"]
        value    = response_body.value["value"]
      }
    }
    dynamic "response_header" {
      for_each = var.uptime_monitor_http.success_assertions.response_header
      content {
        operator = response_header.value["operator"]
        selector = response_header.value["seletor"]
        value    = response_header.value["value"]
      }
    }
    dynamic "status_code" {
      for_each = var.uptime_monitor_http.success_assertions.status_code
      content {
        operator = status_code.value["operator"]
        value    = status_code.value["value"]
      }
    }
  }
}

resource "phare_integration_outgoing_webhook" "outgoing_webhook" {
  name = "${var.resource_name}-${var.integration_webhook.name}"
  settings = {
    url    = var.integration_webhook.settings.url
    secret = var.integration_webhook.settings.secret
  }
}

resource "phare_alert_rule" "incident_created" {
  project_scope  = phare_project.this.slug
  event          = local.alert_rules.incident_created.event # Fixed value?
  scope          = var.alert_rule.incident_created.scope
  integration_id = phare_integration_outgoing_webhook.outgoing_webhook.id # <-- Change Integration ID to match with the resource
  rate_limit     = var.alert_rule.incident_created.rate_limit

  event_settings = var.alert_rule.incident_created.event_settings_json

  integration_settings = var.alert_rule.incident_created.integration_settings_json
}

resource "phare_alert_rule" "incident_recovered" {
  project_scope  = phare_project.this.slug
  event          = local.alert_rules.incident_recovered.event # Fixed value?
  scope          = var.alert_rule.incident_recovered.scope
  integration_id = phare_integration_outgoing_webhook.outgoing_webhook.id # <-- Change Integration ID to match with the resource
  rate_limit     = var.alert_rule.incident_recovered.rate_limit

  event_settings = var.alert_rule.incident_recovered.event_settings_json

  integration_settings = var.alert_rule.incident_recovered.integration_settings_json
}
