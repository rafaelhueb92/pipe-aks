#!/usr/bin/env bash
set -euo pipefail

ENVIRONMENT="${1:-dev}"

case "$ENVIRONMENT" in
  dev)
    LOCATION="eastus"
    STORAGE_ACCOUNT="stpipeaksdev"
    CONTAINER_NAME="tfstate-dev"
    TERRAFORM_RG="rg-tf-dev"
    ;;
  stg)
    LOCATION="eastus2"
    STORAGE_ACCOUNT="stpipeaksstg"
    CONTAINER_NAME="tfstate-stg"
    TERRAFORM_RG="rg-tf-stg"
    ;;
  prod)
    LOCATION="westeurope"
    STORAGE_ACCOUNT="stpipeaksprod"
    CONTAINER_NAME="tfstate-prod"
    TERRAFORM_RG="rg-tf-prod"
    ;;
  *)
    echo "Unsupported environment: $ENVIRONMENT"
    exit 1
    ;;
esac

echo "Using environment: $ENVIRONMENT"

echo "LOCATION=$LOCATION" >> "$GITHUB_ENV"
echo "STORAGE_ACCOUNT=$STORAGE_ACCOUNT" >> "$GITHUB_ENV"
echo "CONTAINER_NAME=$CONTAINER_NAME" >> "$GITHUB_ENV"
echo "TERRAFORM_RG=$TERRAFORM_RG" >> "$GITHUB_ENV"
