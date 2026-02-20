# Copy as Markdown Link

A Chrome extension that copies selected text as a Markdown link.

## Project Structure

```
copy-as-markdown-link/
├── _locales/           # i18n locale files
│   ├── en/             # English
│   ├── zh_CN/          # Simplified Chinese
│   ├── zh_HK/          # Traditional Chinese (Hong Kong)
│   └── zh_TW/          # Traditional Chinese (Taiwan)
├── icons/              # Extension icons (PNG)
├── scripts/            # Build scripts
├── store/              # Chrome Web Store assets
├── background.js       # Service worker (main logic)
├── manifest.json       # Extension manifest
└── CLAUDE.md           # Project documentation
```

## Common Commands

### Generate PNG Icons

After modifying `icons/icon.svg`, regenerate PNG icons:

```bash
uv run python scripts/generate_icons.py
```

This generates:

- `icons/icon16.png`
- `icons/icon48.png`
- `icons/icon128.png`

### Package Extension

Create a zip file for Chrome Web Store submission:

```bash
./scripts/package.sh
```

## Icon Conventions

- **Required sizes**: 16x16, 48x48, 128x128 pixels
- **Naming**: `icon{size}.png` (e.g., `icon16.png`, `icon48.png`, `icon128.png`)
- **Referenced in**: `manifest.json` under `icons` and `action.default_icon`
- **Source**: `icons/icon.svg` (edit this, then regenerate PNGs)

## i18n Conventions

- **Locale folder structure**: `_locales/{locale}/messages.json`
- **Naming convention**: Use Chrome's locale codes (e.g., `en`, `zh_CN`, `zh_TW`, `zh_HK`)
- **Message format**: JSON with `message` and optional `description` fields
