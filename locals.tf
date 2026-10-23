locals {
  #Includes all default values of resources used

  #phare_alert_rule resources default values
  alert_rules = {
    incident_created = {
      event = "uptime.incident.created"
    }
    incident_recovered = {
      event = "uptime.incident.recovered"
    }

  }

}
