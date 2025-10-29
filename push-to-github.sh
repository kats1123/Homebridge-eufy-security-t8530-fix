#!/bin/bash

# Script to push this plugin to your GitHub repository
# Usage: ./push-to-github.sh YOUR_GITHUB_USERNAME "Your Name"

set -e

# Check arguments
if [ "$#" -ne 2 ]; then
    echo "Usage: ./push-to-github.sh YOUR_GITHUB_USERNAME \"Your Name\""
    echo "Example: ./push-to-github.sh kats1123 \"Jonathan Kats\""
    exit 1
fi

GITHUB_USERNAME="$1"
YOUR_NAME="$2"
REPO_NAME="homebridge-eufy-security-t8530"

echo "=========================================="
echo "Setting up GitHub repository"
echo "Username: $GITHUB_USERNAME"
echo "Name: $YOUR_NAME"
echo "Repository: $REPO_NAME"
echo "=========================================="
echo ""

# Update package.json with your information
echo "📝 Updating package.json..."
sed -i.bak "s/YOUR_GITHUB_USERNAME/$GITHUB_USERNAME/g" package.json
sed -i.bak "s/YOUR_NAME/$YOUR_NAME/g" package.json
rm -f package.json.bak
echo "✅ package.json updated"
echo ""

# Initialize git if needed
if [ ! -d .git ]; then
    echo "🔧 Initializing git repository..."
    git init
    echo "✅ Git initialized"
else
    echo "ℹ️  Git already initialized"
fi
echo ""

# Remove old remote if exists
echo "🔧 Configuring git remote..."
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
echo "✅ Remote configured: https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
echo ""

# Stage changes
echo "📦 Staging files..."
git add .
echo "✅ Files staged"
echo ""

# Commit
echo "💾 Creating commit..."
git commit -m "Add T8530 camera support

- Fixed T8530 (device type 55) not being recognized as camera
- Updated device image mapping for T8530
- Modified platform to register T8530 as camera accessory
- Updated config UI to show camera options for T8530
- Added documentation for T8530 fix

Based on homebridge-eufy-security v4.3.7" || echo "ℹ️  Nothing new to commit"
echo ""

# Set main branch
echo "🌿 Setting main branch..."
git branch -M main
echo "✅ Branch set to main"
echo ""

# Push
echo "🚀 Pushing to GitHub..."
echo ""
echo "NOTE: You may be prompted for your GitHub credentials."
echo "If using 2FA, you'll need a Personal Access Token instead of password."
echo ""
read -p "Press Enter to push to GitHub..."

if git push -u origin main; then
    echo ""
    echo "=========================================="
    echo "✅ SUCCESS! Repository pushed to GitHub"
    echo "=========================================="
    echo ""
    echo "Your repository is now at:"
    echo "https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo ""
    echo "To install this version of the plugin:"
    echo "npm install -g github:$GITHUB_USERNAME/$REPO_NAME"
    echo ""
    echo "Next steps:"
    echo "1. Visit your repository on GitHub"
    echo "2. Create a release (optional)"
    echo "3. Share with other T8530 users!"
    echo ""
else
    echo ""
    echo "❌ Push failed. Common solutions:"
    echo ""
    echo "1. Make sure you created the repository on GitHub first:"
    echo "   https://github.com/new"
    echo "   Name it: $REPO_NAME"
    echo ""
    echo "2. If you have 2FA enabled, use a Personal Access Token:"
    echo "   https://github.com/settings/tokens"
    echo ""
    echo "3. Or set up SSH authentication:"
    echo "   https://docs.github.com/en/authentication/connecting-to-github-with-ssh"
    echo ""
    exit 1
fi

