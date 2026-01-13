#!/bin/bash

# Function to sync current branch with develop

local current_branch="${1:-$(git rev-parse --abbrev-ref HEAD)}"

echo "🔄 Syncing with 'develop'..."

# Check if there are uncommitted changes
if ! git diff --quiet || ! git diff --cached --quiet; then
    echo "📦 Stashing uncommitted changes..."
    git stash push -m "gsync: auto-stash before sync with develop"
    local stashed=true
else
    local stashed=false
fi

echo "🔀 Switching to 'develop' branch..."
git checkout develop

if [[ $? -ne 0 ]]; then
    echo "❌ Failed to checkout develop branch"
    return 1
fi

echo "⬇️  Pulling latest changes from 'develop'..."
git pull

if [[ $? -ne 0 ]]; then
    echo "❌ Failed to pull from develop"
    git checkout "$current_branch"
    return 1
fi

echo "🔀 Switching back to '$current_branch'..."
git checkout "$current_branch"

if [[ $? -ne 0 ]]; then
    echo "❌ Failed to checkout $current_branch"
    return 1
fi

echo "🔗 Merging 'develop' into '$current_branch'..."
git merge develop

if [[ $? -ne 0 ]]; then
    echo "❌ Merge failed. Please resolve conflicts manually."
    return 1
fi

# Restore stashed changes if any were stashed
if [[ "$stashed" == true ]]; then
    echo "📦 Restoring stashed changes..."
    git stash pop
    
    if [[ $? -ne 0 ]]; then
        echo "⚠️  Warning: Failed to restore stashed changes. Use 'git stash list' to see your stashes."
    fi
fi

echo "✅ Successfully synced '$current_branch' with 'develop'!"