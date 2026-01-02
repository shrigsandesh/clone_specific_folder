#!/bin/bash

# Check if correct number of arguments is provided
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <repo_url> <folder_path> <destination_directory>"
    exit 1
fi

# Assign arguments to variables
REPO_URL="$1"
FOLDER_PATH="$2"
DEST_DIR="$3"

# Create and enter destination directory
mkdir -p "$DEST_DIR"
cd "$DEST_DIR" || exit

# Initialize git repo
git init

# Add remote origin
git remote add origin "$REPO_URL"

# Enable sparse-checkout
git sparse-checkout init --cone
git sparse-checkout set "$FOLDER_PATH"

# Determine default branch (fetch and check for main or master)
BRANCH=$(git remote show origin | awk '/HEAD branch/ {print $NF}')
if [ -z "$BRANCH" ]; then
    BRANCH="main"  # Fallback if detection fails
fi

# Pull only the specific folder
git pull origin "$BRANCH"

echo "Cloned '$FOLDER_PATH' from '$REPO_URL' into '$DEST_DIR'"

