#!/bin/bash

################################################################################
# TrackStudio Deployment Script
################################################################################

set -e

echo "🚀 Deploying TrackStudio to production..."

REMOTE_USER="${REMOTE_USER:-andrew}"
REMOTE_HOST="${REMOTE_HOST:-mule.nlaakstudios}"
REMOTE_PATH="/home/${REMOTE_USER}/trackstudio"
LOCAL_ORCHESTRATOR="${LOCAL_ORCHESTRATOR:-$HOME/trackstudio-repos/track-studio-orchestrator}"
LOCAL_WEBAPP="${LOCAL_WEBAPP:-$HOME/trackstudio-repos/track-studio-webapp}"

# Deploy orchestrator
echo "📦 Deploying orchestrator..."
rsync -avz --progress \
  --exclude 'data/' \
  --exclude 'storage/' \
  --exclude '.git/' \
  "$LOCAL_ORCHESTRATOR/" \
  "$REMOTE_USER@$REMOTE_HOST:$REMOTE_PATH/orchestrator/"

# Deploy webapp
echo "🎨 Deploying webapp..."
rsync -avz --progress \
  --exclude 'node_modules/' \
  --exclude '.next/' \
  --exclude '.git/' \
  "$LOCAL_WEBAPP/" \
  "$REMOTE_USER@$REMOTE_HOST:$REMOTE_PATH/webapp/"

# Setup and restart on remote
ssh "$REMOTE_USER@$REMOTE_HOST" << 'REMOTE'
  # Build orchestrator
  cd ~/trackstudio/orchestrator
  go build -o bin/server cmd/server/main.go
  
  # Build webapp
  cd ~/trackstudio/webapp
  npm install
  npm run build
  
  # Restart services
  sudo systemctl restart track-studio-orchestrator
  sudo systemctl restart track-studio-webapp
  
  echo "✅ Deployment complete"
REMOTE

echo "✅ All done!"
