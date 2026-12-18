#!/usr/bin/env bash
# PR validation pattern for Salesforce metadata
set -euo pipefail

TARGET_ORG="${SF_TARGET_ORG:-full01}"
TEST_LEVEL="${TEST_LEVEL:-RunLocalTests}"
SOURCE_DIR="${SOURCE_DIR:-force-app}"

echo "Validating against ${TARGET_ORG} (dry-run), test level: ${TEST_LEVEL}"

sf project deploy start \
  --source-dir "${SOURCE_DIR}" \
  --target-org "${TARGET_ORG}" \
  --dry-run \
  --wait 90 \
  --test-level "${TEST_LEVEL}" \
  --verbose

echo "Validation deploy finished OK."
