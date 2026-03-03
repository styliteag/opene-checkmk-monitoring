#!/bin/bash
# Test script for Open-E JovianDSS Checkmk REST API integration
#
# This is the same command used in Checkmk's "Individual program call"
# configuration. Use it to verify API access before setting up the integration.
#
# Usage: ./check-opene-api.sh <OPEN-E-IP> <USERNAME> <PASSWORD> [PORT]
#
# Example: ./check-opene-api.sh 192.168.0.100 admin MySecret123

set -eu

HOST="${1:?Usage: $0 <OPEN-E-IP> <USERNAME> <PASSWORD> [PORT]}"
USER="${2:?Username required}"
PASS="${3:?Password required}"
PORT="${4:-82}"

curl -k -s -X GET \
  -u "${USER}:${PASS}" \
  -H 'Content-Type: application/json' \
  "https://${HOST}:${PORT}/api/v3/monitoring/check-mk" \
  | python3 -c 'import json,sys;obj=json.load(sys.stdin);print(obj["data"]["output"]);'
