#!/bin/bash
# guard-deploy.sh — ask before deploying, notify when done
set -e

echo "Building..."
npm run build

agentpager ask "Build passed. Deploy to production?" \
  || { echo "Deploy cancelled."; exit 1; }

./deploy.sh

agentpager notify "Deployed successfully"
