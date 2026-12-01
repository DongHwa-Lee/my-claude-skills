#!/bin/bash
# Paste this into: claude.ai cloud environment > Edit > Setup script
# Replace YOUR_GITHUB_ID with your GitHub username. The repository must be PUBLIC.
REPO="https://github.com/YOUR_GITHUB_ID/my-claude-skills"
D=/tmp/my-claude-skills
rm -rf "$D"
if timeout 120 git clone -q --depth 1 "$REPO" "$D"; then
  # skill-creator is already built into claude.ai cloud sessions, so skip the duplicate there
  SKIP_SKILLS="skill-creator" bash "$D/install.sh" || echo "some skills failed to install"
else
  echo "skills repo clone failed: $REPO"
fi
exit 0   # never block session start
