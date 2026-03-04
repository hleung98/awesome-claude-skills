#!/bin/bash
set -euo pipefail

# Only run in remote/web environment
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Upgrade setuptools first - required to build pysher (composio dependency)
pip install --upgrade setuptools wheel --ignore-installed

# Install composio - required by the /connect-apps:setup command
pip install composio
