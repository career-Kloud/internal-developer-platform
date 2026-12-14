# Port's catalog is modelled as code with the official Port Terraform provider.
# Blueprints must exist before entities/relations that reference them.

resource "port_blueprint" "team" {
  title      = "Team"
  icon       = "Team"
  identifier = "team"

  properties = {
    string_props = {
      "slack-channel" = {
        title  = "Slack channel"
        format = "url"
      }
      "cost-centre" = {
        title = "Cost centre"
      }
    }
  }
}

resource "port_blueprint" "service" {
  title      = "Service"
  icon       = "Microservice"
  identifier = "service"

  properties = {
    string_props = {
      "language" = {
        title = "Language"
        enum  = ["Python", "Go", "TypeScript", "Java"]
      }
      "lifecycle" = {
        title = "Lifecycle"
        enum  = ["experimental", "production", "deprecated"]
      }
      "repository-url" = {
        title  = "Repository URL"
        format = "url"
      }
      "documentation-url" = {
        title  = "Documentation URL"
        format = "url"
      }
      "deployment-environment" = {
        title = "Deployment environment"
        enum  = ["dev", "staging", "production"]
      }
      "criticality" = {
        title = "Criticality"
        enum  = ["low", "medium", "high", "critical"]
      }
    }

    number_props = {
      "replica-count" = {
        title   = "Replica count"
        default = 1
        minimum = 0
      }
    }

    boolean_props = {
      "internet-facing" = {
        title   = "Internet facing"
        default = false
      }
    }

    array_props = {
      "tags" = {
        title        = "Tags"
        string_items = {}
      }
    }
  }

  relations = {
    "team" = {
      title    = "Owning team"
      target   = port_blueprint.team.identifier
      required = true
      many     = false
    }
  }
}

resource "port_blueprint" "environment" {
  title      = "Environment"
  icon       = "Environment"
  identifier = "environment"

  properties = {
    string_props = {
      "cloud-project" = { title = "GCP project ID" }
      "region"        = { title = "Region" }
      "cluster-name"  = { title = "GKE cluster" }
      "status" = {
        title = "Status"
        enum  = ["requested", "provisioning", "ready", "failed", "deleted"]
      }
    }
  }
}

resource "port_blueprint" "deployment" {
  title      = "Deployment"
  icon       = "Deployment"
  identifier = "deployment"

  properties = {
    string_props = {
      "image-digest" = { title = "Image digest" }
      "git-sha"      = { title = "Git commit SHA" }
      "namespace"    = { title = "Kubernetes namespace" }
      "status" = {
        title = "Deployment status"
        enum  = ["pending", "running", "succeeded", "failed", "rolled-back"]
      }
      "deployed-at" = {
        title  = "Deployed at"
        format = "date-time"
      }
    }
  }

  relations = {
    "service" = {
      title    = "Service"
      target   = port_blueprint.service.identifier
      required = true
      many     = false
    }
    "environment" = {
      title    = "Environment"
      target   = port_blueprint.environment.identifier
      required = true
      many     = false
    }
  }
}

resource "port_entity" "platform_team" {
  identifier = "platform-engineering"
  title      = "Platform Engineering"
  blueprint  = port_blueprint.team.identifier
  properties = {
    string_props = {
      "cost-centre" = "PLATFORM"
    }
  }
}

resource "port_entity" "sample_service" {
  identifier = "reference-api"
  title      = "Reference API"
  blueprint  = port_blueprint.service.identifier
  properties = {
    string_props = {
      "language"             = "Python"
      "lifecycle"            = "experimental"
      "repository-url"       = "https://github.com/REPLACE_ORG/reference-api"
      "documentation-url"   = "https://github.com/REPLACE_ORG/reference-api/blob/main/README.md"
      "deployment-environment" = "dev"
      "criticality"          = "medium"
    }
    number_props = {
      "replica-count" = 2
    }
    boolean_props = {
      "internet-facing" = false
    }
    array_props = {
      "tags" = ["golden-path", "fastapi", "gke"]
    }
  }
  relations = {
    single_relations = {
      "team" = port_entity.platform_team.identifier
    }
  }
  depends_on = [port_blueprint.service, port_entity.platform_team]
}

resource "port_scorecard" "service_readiness" {
  blueprint = port_blueprint.service.identifier
  title     = "Service Production Readiness"
  identifier = "service-production-readiness"

  levels = [
    {
  title = "Bronze"
  color = "bronze"
},
    {
  title = "Silver"
  color = "silver"
},
    {
  title = "Gold"
  color = "gold"
}
  ]

  rules = [
    {
      identifier = "has-owner"
      title      = "Service has an owner"
      level      = "Bronze"
      query = {
        conditions = [
          jsonencode({
            property = "$team"
            operator = "isNotEmpty"
          })
        ]
      }
    },
    {
      identifier = "has-repository"
      title      = "Service has a source repository"
      level      = "Silver"
      query = {
        conditions = [
          jsonencode({
            property = "repository-url"
            operator = "isNotEmpty"
          })
        ]
      }
    },
    {
      identifier = "has-production-lifecycle"
      title      = "Service lifecycle is declared"
      level      = "Gold"
      query = {
        conditions = [
          jsonencode({
            property = "lifecycle"
            operator = "isNotEmpty"
          })
        ]
      }
    }
  ]
}


# Port self-service action. The webhook endpoint is a controlled dispatch bridge
# (for example, a small Cloud Run service) that validates the Port payload and
# dispatches pipelines/port-scaffold-service.yml using a narrowly scoped GitHub App.
resource "port_action" "scaffold_service" {
  title      = "Create a new service"
  icon       = "Microservice"
  identifier = "scaffold-service"

  self_service_trigger = {
    operation           = "CREATE"
    blueprint_identifier = port_blueprint.service.identifier

    user_properties = {
      string_props = {
        "service_name" = {
          title     = "Service name"
          required  = true
          min_length = 2
          max_length = 40
          pattern   = "^[a-z0-9]([-a-z0-9]*[a-z0-9])?$"
        }
        "description" = {
          title    = "Description"
          required = true
        }
        "owner_team" = {
          title     = "Owning team"
          required  = true
          format    = "entity"
          blueprint = port_blueprint.team.identifier
        }
      }
    }
  }

  webhook_method = {
    url = var.port_action_webhook_url
    body = jsonencode({
      service_name = "{{ .inputs.service_name }}"
      description  = "{{ .inputs.description }}"
      owner_team   = "{{ .inputs.owner_team }}"
      run_id       = "{{ .run.id }}"
    })
  }

  depends_on = [
    port_blueprint.service,
    port_blueprint.team
  ]
}

