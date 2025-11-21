#!/bin/bash
# upload_to_github.sh
# Script to upload downloaded packages to GitHub

REPO_DIR="sap-packages-repo"
GITHUB_URL="https://github.com/ankit-gitt/CPI_ARTIFACT"
ARTIFACTS_DIR="Artifacts" #change-dir name where artifacts are stored after downloading from Integration suite.

# Create repo directory if not exists
if [ ! -d "$REPO_DIR" ]; then
  mkdir "$REPO_DIR"
  cd "$REPO_DIR"
  git init
  git remote add origin "$GITHUB_URL"
else
  cd "$REPO_DIR"
fi

# Copy downloaded packages into repo
cp ../"$ARTIFACTS_DIR"/*.zip .

# Stage changes
git add .

# Commit changes
git commit -m "Add SAP Integration Suite packages"

# Push to GitHub
git push origin main

# Confirmation message
echo "✅ Packages uploaded to GitHub repository: $GITHUB_URL"
