#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../environments/poc"
umask 077
case "${1:-}" in
  init) terraform init -backend-config=backend.hcl ;;
  validate) terraform fmt -check -recursive ../..; terraform validate ;;
  plan) terraform plan -out=foundation.tfplan ;;
  apply) terraform apply foundation.tfplan; rm -f foundation.tfplan ;;
  drift) terraform plan -detailed-exitcode ;;
  *) echo 'Usage: foundation.sh init|validate|plan|apply|drift'; exit 2 ;;
esac
