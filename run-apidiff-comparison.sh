#!/bin/bash

set -e  # Exit on any error

# 1. Check that go is installed
echo "📦 Checking if Go is installed..."
if ! command -v go &> /dev/null; then
    echo "Error: Go is not installed or not in PATH"
    exit 1
fi

# 2. Check that apidiff is installed
echo "📦 Checking if apidiff is installed..."
if ! command -v apidiff &> /dev/null; then
    echo "Error: apidiff is not installed or not in PATH"
    exit 1
fi

# Ensure we're in a git repository
if ! git rev-parse --git-dir &> /dev/null; then
    echo "Error: Not in a git repository"
    exit 1
fi

# 3. Checkout the current repo to HEAD^
echo "Checking out HEAD^ to create old export..."
git checkout HEAD^

# 4. Create an old export
echo "Creating old export with apidiff..."
apidiff -m -w old.export .

# 5. Checkout the current repo back to main/original branch
echo "Checking out back to main"
git checkout main

# 6. Create a new export
echo "Creating new export with apidiff..."
apidiff -m -w new.export .

# 7. Run the comparison
echo "🔍 Running API diff comparison..."
echo "================================"
apidiff -m old.export new.export
