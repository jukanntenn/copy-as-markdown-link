# Release Guide

This document explains how to create a new release of the "Copy as Markdown Link" browser extension.

## Automated Release Process

This project uses GitHub Actions to automatically package and create a draft release when a version tag is pushed.

### How It Works

1. You push a version tag (e.g., `v0.0.2`)
2. GitHub Actions workflow is triggered
3. The extension is automatically packaged
4. A **draft release** is created with the zip file attached
5. You review and publish the draft release
6. Users can download and install directly from GitHub

## Creating a New Release

### Option 1: Using Git CLI (Recommended)

```bash
# 1. Update version numbers
# Edit package.json and manifest.json to update version
# For example: "0.0.1" -> "0.0.2"

# 2. Update CHANGELOG.md
# Add a new section for the new version

# 3. Commit changes
git add package.json manifest.json CHANGELOG.md
git commit -m "Bump version to 0.0.2"

# 4. Create and push tag (this triggers the release workflow)
git tag v0.0.2
git push origin main
git push origin v0.0.2

# 5. Wait for workflow to complete, then publish the draft release
# Visit: https://github.com/jukanntenn/copy-as-markdown-link/releases
# Click "Edit" on the draft release, then "Publish release"
```

### Option 2: Using GitHub CLI (gh)

```bash
# 1. Update version numbers (as in Option 1)

# 2. Commit and tag
git add package.json manifest.json CHANGELOG.md
git commit -m "Bump version to 0.0.2"
git tag v0.0.2

# 3. Push tag (triggers workflow)
git push origin main
git push origin v0.0.2

# 4. After workflow completes, edit and publish the draft release
gh release edit v0.0.2 --draft=false
```

### Option 3: Using GitHub Web Interface

1. Go to **https://github.com/jukanntenn/copy-as-markdown-link/releases**
2. Click **"Draft a new release"**
3. Fill in the release information:
   - **Tag version**: Choose or create a new tag (e.g., `v0.0.2`)
   - **Release title**: Same as tag (e.g., `v0.0.2`)
   - **Description**: Add release notes (what's new in this version)
4. Click **"Publish release"**
5. Wait for the GitHub Actions workflow to complete
6. The packaged zip file will appear in the Release assets

## Version Guidelines

Follow [Semantic Versioning](https://semver.org/):

- **MAJOR version** (e.g., 1.0.0 → 2.0.0): Incompatible changes
- **MINOR version** (e.g., 1.0.0 → 1.1.0): New features, backward compatible
- **PATCH version** (e.g., 0.0.1 → 0.0.2): Bug fixes, backward compatible

### Version Update Checklist

When updating versions, remember to update **both**:

1. **package.json** - `version` field
2. **manifest.json** - `version` field

These must match!

Example:

```json
// package.json
{
  "version": "0.0.2"
}

// manifest.json
{
  "version": "0.0.2"
}
```

## Release Notes Template

```
## [0.0.2] - 2026-01-XX

### Added
- New feature A
- New feature B

### Changed
- Updated feature C to work better

### Fixed
- Fixed bug D
- Fixed issue with feature E

### Removed
- Removed deprecated feature F
```

## Monitoring the Release Process

After pushing a tag:

1. Go to the **Actions** tab in your repository
2. Click on the latest "Tag Release" workflow run
3. Watch the progress in real-time
4. Once completed, a draft release will be created
5. Review the draft release and click "Publish release" when ready

## User Installation Instructions

Share these instructions with users who want to install the extension:

### Installing from GitHub Release

1. Go to [Releases Page](https://github.com/jukanntenn/copy-as-markdown-link/releases)
2. Download the latest `copy-as-markdown-link-vX.X.X.zip` file
3. Extract the downloaded zip file
4. Open your Chrome browser and go to `chrome://extensions/`
5. Enable "Developer mode" (toggle in the top right)
6. Click "Load unpacked" button
7. Select the extracted extension folder
8. The extension is now installed!

### Chrome/Edge Installation

**Chrome:**

```
chrome://extensions/ → Enable "Developer mode" → "Load unpacked"
```

**Edge:**

```
edge://extensions/ → Enable "Developer mode" → "Load unpacked"
```

### Verifying Installation

After installation:

1. The extension icon should appear in your browser
2. Right-click on any text selection
3. You should see "Copy as Markdown Link" in the context menu

## Troubleshooting

### Workflow failed

- Check that both `package.json` and `manifest.json` have the same version
- Ensure the tag format is correct (e.g., `v0.0.2`, not `0.0.2`)
- Check the Actions tab for detailed error logs

### Draft release not created

- Verify the workflow completed successfully
- Check that the tag was pushed correctly (`git push origin v0.0.2`)
- Ensure the GitHub Actions token has write permissions

### Version mismatch in zip filename

- The workflow automatically renames the zip to match the tag version
- If package.json version differs from tag, the tag version takes precedence

### Users can't install the extension

- Make sure users extract the zip file before loading
- Verify they're loading the folder, not the zip file itself
- Check that the extracted folder contains `manifest.json`

## Example Workflow

Here's a complete example of releasing version 0.0.2:

```bash
# 1. Make your changes
# ... edit code ...

# 2. Update version numbers
vim package.json    # Change to "0.0.2"
vim manifest.json   # Change to "0.0.2"

# 3. Update changelog
vim CHANGELOG.md    # Add v0.0.2 section

# 4. Commit changes
git add .
git commit -m "Release v0.0.2: Add new feature"

# 5. Create and push tag (triggers workflow)
git tag v0.0.2
git push origin main
git push origin v0.0.2

# 6. Wait for workflow to complete, then publish the draft release
# Visit: https://github.com/jukanntenn/copy-as-markdown-link/releases
```

## Automation Details

The GitHub Actions workflow:

- **Trigger**: Automatically runs when a version tag (v\*) is pushed
- **Build**: Runs on Ubuntu-latest with Node.js 24
- **Package**: Executes `npm run package` script
- **Release**: Creates a draft release with the zip file attached
- **Duration**: Typically completes in 1-2 minutes

**Workflow file:** `.github/workflows/release.yml`

## Related Files

- `.github/workflows/release.yml` - GitHub Actions workflow
- `scripts/package.sh` - Packaging script
- `package.json` - Version and scripts configuration
- `manifest.json` - Extension configuration
- `CHANGELOG.md` - Version history
