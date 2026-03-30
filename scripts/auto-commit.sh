#!/bin/bash
# Auto-commit script - make a commit and push to GitHub

#!/bin/bash

# Configuration
COMMIT_MESSAGE="${1:-[Update] Regular maintenance commit}"
BRANCH="${2:-main}"

echo "Starting auto-commit..."
echo "Branch: $BRANCH"
echo "Message: $COMMIT_MESSAGE"

# Add all changes
git add .
echo "✓ Changes staged"

# Create commit
git commit -m "$COMMIT_MESSAGE"
echo "✓ Commit created"

# Push to GitHub
git push origin $BRANCH
echo "✓ Pushed to GitHub"

echo "✅ Auto-commit completed successfully!"
