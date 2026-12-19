#!/usr/bin/env bash
# Build the site and publish it. Needs AWS credentials. Extra arguments go to pulumi up.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
(cd ../site && npm ci --silent && npm run build)
npm ci --silent
# There are no secrets in this stack, so the passphrase is empty on purpose.
export PULUMI_CONFIG_PASSPHRASE=""
pulumi up --stack prod "$@"
