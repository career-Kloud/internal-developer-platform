#!/bin/bash
# drift-check.sh
# Runs as a scheduled CI job to detect infrastructure drift

set -e

terraform init -input=false

# Plan with detailed exit code. Temporarily disable exit-on-error
# because exit code 2 means drift was detected, not that the command failed.
set +e
terraform plan -refresh-only -detailed-exitcode -input=false -out=tfplan
EXIT_CODE=$?
set -e

if [ $EXIT_CODE -eq 2 ]; then
  echo "DRIFT DETECTED: Remote infrastructure has changed outside Terraform"

  # Show what changed
  terraform show tfplan

  # Send a notification (Slack example)
  curl -X POST -H 'Content-type: application/json' \
    --data '{"text":"Infrastructure drift detected in production. Run terraform plan to review."}' \
    "$SLACK_WEBHOOK_URL"

  exit 1
elif [ $EXIT_CODE -eq 1 ]; then
  echo "ERROR: Plan failed"
  exit 1
else
  echo "OK: No drift detected"
fi