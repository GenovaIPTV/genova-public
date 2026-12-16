#!/usr/bin/env bash
# Publish the static site to OVH (shared hosting, root folder www) over SFTP.
# Needs: lftp, and OVH_FTP_PASSWORD in the environment. Never deletes remote files.
set -euo pipefail
: "${OVH_FTP_PASSWORD:?OVH_FTP_PASSWORD is not set}"
HOST="${OVH_FTP_HOST:-ftp.cluster129.hosting.ovh.net}"
USER="${OVH_FTP_USER:-mainthj}"
cd "$(dirname "$0")/.."
lftp -u "$USER","$OVH_FTP_PASSWORD" "sftp://$HOST" <<LFTP
set sftp:auto-confirm yes
set net:max-retries 3
mirror -R --verbose --exclude-glob .git --exclude-glob .github --exclude-glob .claude --exclude-glob scripts --exclude-glob README.md --exclude-glob worktrees ./ www/
bye
LFTP
