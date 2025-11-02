#!/bin/bash

# GitHub Deployment Script for GWDI Analysis Project
# This script helps automate the GitHub deployment process

echo "=========================================="
echo "GWDI Analysis - GitHub Deployment Helper"
echo "=========================================="
echo ""

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "❌ Error: Not a git repository. Please run 'git init' first."
    exit 1
fi

echo "✅ Git repository detected"
echo ""

# Prompt for GitHub username
read -p "Enter your GitHub username: " GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ Error: GitHub username is required"
    exit 1
fi

# Prompt for repository name (with default)
read -p "Enter repository name [groundwater-drought-analysis]: " REPO_NAME
REPO_NAME=${REPO_NAME:-groundwater-drought-analysis}

echo ""
echo "📋 Configuration:"
echo "   Username: $GITHUB_USERNAME"
echo "   Repository: $REPO_NAME"
echo ""

# Check if remote already exists
if git remote get-url origin &>/dev/null; then
    echo "⚠️  Remote 'origin' already exists:"
    git remote get-url origin
    read -p "Do you want to replace it? (y/N): " REPLACE
    if [[ $REPLACE =~ ^[Yy]$ ]]; then
        git remote remove origin
        echo "✅ Removed old remote"
    else
        echo "❌ Aborted. Please remove or rename the existing remote manually."
        exit 1
    fi
fi

# Add remote
echo ""
echo "🔗 Adding GitHub remote..."
git remote add origin "https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"

if [ $? -eq 0 ]; then
    echo "✅ Remote added successfully"
else
    echo "❌ Failed to add remote"
    exit 1
fi

echo ""
echo "📤 Pushing to GitHub..."
echo "   (You may be prompted for authentication)"
echo ""

# Push to GitHub
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "🎉 SUCCESS! Repository deployed!"
    echo "=========================================="
    echo ""
    echo "📍 Your repository URL:"
    echo "   https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo ""
    echo "📋 Next steps:"
    echo "   1. Visit your repository on GitHub"
    echo "   2. Add a description and topics"
    echo "   3. Consider adding a license"
    echo "   4. Share with collaborators!"
    echo ""
else
    echo ""
    echo "=========================================="
    echo "⚠️  Push failed or requires authentication"
    echo "=========================================="
    echo ""
    echo "Common solutions:"
    echo "1. First, create the repository on GitHub:"
    echo "   → https://github.com/new"
    echo ""
    echo "2. If authentication failed, use a Personal Access Token:"
    echo "   → https://github.com/settings/tokens"
    echo ""
    echo "3. Then try pushing again:"
    echo "   git push -u origin main"
    echo ""
fi

