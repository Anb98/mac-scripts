#!/bin/bash

local protected_branches=("main" "master" "develop" "staging")

echo "🧹 Searching for local branches to prune..." 

# Get all local branches, excluding the current branch (marked with *)
local branches=$(git branch | sed 's/^[* ] //' | grep -v '^$')

local deleted_count=0

# Iterate over each branch
while IFS= read -r branch; do
    # Check if the branch is in the protected list
    local is_protected=false
    for protected in "${protected_branches[@]}"; do
        if [[ "$branch" == "$protected" ]]; then
            is_protected=true
            break
        fi
    done
    
    # If not protected, delete it
    if [[ "$is_protected" == false ]]; then
        echo "❌ Deleting branch: $branch"
        git branch -D "$branch"
        ((deleted_count++))
    fi
done <<< "$branches"

if [[ $deleted_count -eq 0 ]]; then
    echo "ℹ️  No branches found to delete."
else
    echo "✅ Branch cleanup completed! Deleted $deleted_count branches."
fi