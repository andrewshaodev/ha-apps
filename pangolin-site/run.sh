#!/bin/sh
set -e
OPTS=/data/options.json
export PANGOLIN_ENDPOINT="$(jq -r .endpoint "$OPTS")"
export NEWT_ID="$(jq -r .site_id "$OPTS")"
export NEWT_SECRET="$(jq -r .site_secret "$OPTS")"
export MTU="$(jq -r '.mtu // 1200' "$OPTS")"
if [ -z "$PANGOLIN_ENDPOINT" ] || [ -z "$NEWT_ID" ] || [ -z "$NEWT_SECRET" ]; then
  echo "endpoint, site_id and site_secret must all be set on the Configuration tab"
  exit 1
fi
echo "Starting newt (MTU $MTU)"
exec /usr/local/bin/newt
