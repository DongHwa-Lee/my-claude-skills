#!/bin/bash
# Paste this into: claude.ai cloud environment > Edit > Setup script
# The repository must stay PUBLIC (setup scripts cannot fetch private repositories).
REPO="https://github.com/DongHwa-Lee/my-claude-skills"
D=/tmp/my-claude-skills
rm -rf "$D"
if timeout 120 git clone -q --depth 1 "$REPO" "$D"; then
  # skill-creator is already built into claude.ai cloud sessions, so skip the duplicate there
  SKIP_SKILLS="skill-creator" bash "$D/install.sh" || echo "some skills failed to install"
else
  echo "skills repo clone failed: $REPO"
fi
exit 0   # never block session start
