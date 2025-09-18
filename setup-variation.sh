#!/bin/bash
# setup-variation.sh

# Get the new project name
read -p "Enter new project name: " NEW_PROJECT_NAME
read -p "Enter new repository URL: " NEW_REPO_URL

# Copy the project
cp -r . "../$NEW_PROJECT_NAME"
cd "../$NEW_PROJECT_NAME"

# Remove old git history
rm -rf .git

# Initialize new git repo
git init
git add .
git commit -m "Initial commit for $NEW_PROJECT_NAME"

# Add new remote
git remote add origin "$NEW_REPO_URL"
git push -u origin main

echo "✅ New variation created: $NEW_PROJECT_NAME"
echo "📁 Location: $(pwd)"
echo "🔗 Repository: $NEW_REPO_URL"