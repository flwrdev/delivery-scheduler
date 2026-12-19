#!/usr/bin/env bash
# Builds and pushes the Cloud Run image, then deploys it.
# Live GCP project is flowercart-scheduler (console display name "jhay").
# Do not use the old id jhay-510919.
set -euo pipefail

PROJECT_ID="flowercart-scheduler"
REGION="us-central1"
SERVICE="delivery-scheduler"
IMAGE="us-central1-docker.pkg.dev/${PROJECT_ID}/cloud-run-source-deploy/${SERVICE}:latest"

gcloud auth configure-docker us-central1-docker.pkg.dev --quiet

docker build -t "${IMAGE}" .

docker push "${IMAGE}"

gcloud run deploy "${SERVICE}" \
  --image "${IMAGE}" \
  --region "${REGION}" \
  --project "${PROJECT_ID}" \
  --quiet
