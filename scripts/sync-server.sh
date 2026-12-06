#!/usr/bin/env bash
#
# Copy the refreshed index to a server that serves it (the Coolify container cannot write its data volume).
#
#   UI_INDEXER_SYNC_TO=host:/path/to/data bash scripts/sync-server.sh
#
# Does nothing when UI_INDEXER_SYNC_TO is unset. Copies only what refresh.sh regenerates; never deletes on the
# server. schedule/install.sh runs it after each successful refresh when the variable is set at install time.

set -euo pipefail
cd "$(dirname "$0")/../data"

TO="${UI_INDEXER_SYNC_TO:-}"
[ -n "$TO" ] || { echo "UI_INDEXER_SYNC_TO not set: nothing to sync"; exit 0; }

rsync -rlt catalog.json embeddings.json embeddings.npy registries.json registries.md INDEX.md themes.json \
  extra-registries.json survey/ "${TO%/}/"
echo "synced data to $TO"
