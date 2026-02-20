#!/bin/bash

# Copy as Markdown Link - Package Script
# This script creates a zip file ready for Chrome Web Store upload

set -e  # Exit on error

# Get the script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

# Change to project directory
cd "$PROJECT_DIR"

# Get version from package.json
VERSION=$(node -p "require('./package.json').version")
DIST_DIR="$PROJECT_DIR/dist"
BUILD_DIR="$DIST_DIR/build"
ZIP_FILE="$DIST_DIR/copy-as-markdown-link-v$VERSION.zip"

echo "📦 Packaging Copy as Markdown Link v$VERSION"

# Clean previous builds
echo "🧹 Cleaning previous builds..."
rm -rf "$DIST_DIR"
mkdir -p "$BUILD_DIR"

# Copy essential files
echo "📋 Copying files..."
cp "$PROJECT_DIR/manifest.json" "$BUILD_DIR/"
cp "$PROJECT_DIR/background.js" "$BUILD_DIR/"
cp "$PROJECT_DIR/README.md" "$BUILD_DIR/"
cp "$PROJECT_DIR/LICENSE" "$BUILD_DIR/"
cp "$PROJECT_DIR/CHANGELOG.md" "$BUILD_DIR/"
cp -r "$PROJECT_DIR/icons" "$BUILD_DIR/"
cp -r "$PROJECT_DIR/_locales" "$BUILD_DIR/"

# Verify copied files
echo "✅ Verifying copied files..."
if [ ! -f "$BUILD_DIR/manifest.json" ]; then
    echo "❌ Error: manifest.json not found!"
    exit 1
fi

if [ ! -f "$BUILD_DIR/background.js" ]; then
    echo "❌ Error: background.js not found!"
    exit 1
fi

if [ ! -d "$BUILD_DIR/icons" ]; then
    echo "❌ Error: icons directory not found!"
    exit 1
fi

if [ ! -d "$BUILD_DIR/_locales" ]; then
    echo "❌ Error: _locales directory not found!"
    exit 1
fi

# Create zip with files at root level (no nested folder)
echo "🗜️  Creating zip archive..."
(cd "$BUILD_DIR" && zip -r "$ZIP_FILE" . -q)

# Get file size
FILE_SIZE=$(du -h "$ZIP_FILE" | cut -f1)
FILE_SIZE_BYTES=$(du -b "$ZIP_FILE" | cut -f1)

echo ""
echo "✅ Package created successfully!"
echo "📦 File: $ZIP_FILE"
echo "📊 Size: $FILE_SIZE ($FILE_SIZE_BYTES bytes)"
echo ""
echo "📤 Upload this file to the Chrome Web Store:"
echo "   https://chrome.google.com/webstore/devconsole"
echo ""
echo "📋 Don't forget to:"
echo "   - Prepare at least 1 screenshot for the store listing"
echo "   - Review store/STORE_LISTING.md for listing content"
echo "   - Test the extension before uploading"
