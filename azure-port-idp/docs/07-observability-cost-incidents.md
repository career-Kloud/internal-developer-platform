# 7. Observability Plane

## Azure Monitor and Log Analytics

AKS monitoring sends container and platform logs to Log Analytics. Azure Monitor provides metrics, alerts and dashboards. Application Insights provides application telemetry. Configure diagnostic settings for ACR, PostgreSQL, Service Bus, AKS and Key Vault.

## Datadog

Deploy the Datadog Agent or OpenTelemetry Collector on AKS. Connect the Azure subscription integration and configure the correct Datadog site. Store API keys in HCP Vault or Key Vault. Standardise service, environment, version, owner and cost-centre tags.

## Kubecost

Install Kubecost on AKS using the supported Helm chart. Configure Azure billing integration and allocation labels. Validate subscription billing export and permissions before enabling chargeback.

## Rootly

Connect Azure Monitor alerts and/or Datadog monitors to Rootly. Map Port service ownership to escalation policies, responders and incident metadata.

## OpenTelemetry

The Collector baseline accepts OTLP and exports telemetry to a configured Datadog OTLP endpoint. Set endpoint and API credentials as runtime secrets. Validate exporter compatibility against the exact Collector release. Do not use debug exporters as production destinations.

## Guided lab

1. Deploy the reference service to AKS.
2. Generate requests and inspect Container Insights.
3. Configure Datadog Azure integration and correlate traces.
4. Deploy Kubecost and inspect namespace/team cost.
5. Create a controlled alert and verify Rootly incident creation.
6. Link alert/service ownership back to Port.
