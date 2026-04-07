---
name: figma-mcp-asset-real-name
description: When extracting or downloading assets from Figma MCP, always use the actual Figma-assigned asset name instead of random hash-based filenames.
---

# Figma MCP Asset Real Name Skill

## Purpose
When Figma MCP downloads or extracts assets, do not keep random/hash/generated filenames.
Always check the original asset name in Figma and save the file using that real name.

## Rule
For every extracted/downloaded asset:

1. Read the asset metadata from Figma MCP.
2. Find the original name assigned in Figma.
3. Use that name as the output filename.
4. Do not use random hash names unless no valid Figma name exists.
5. If the name contains invalid filesystem characters, sanitize it safely.
6. Keep the extension based on actual asset type (`.svg`, `.png`, `.jpg`, etc.).

## Naming Priority
Use this priority order:

1. Explicit asset/component/layer name from Figma
2. Export setting name from Figma, if available
3. Logical parent + child name combination
4. Fallback generated name only if none of the above exists

## Output Rules
- Convert spaces to underscores or hyphens consistently
- Remove invalid filename characters like `\ / : * ? " < > |`
- Keep names human-readable
- Preserve semantic meaning
- Avoid random suffixes unless required for duplicate resolution

## Duplicate Handling
If two assets resolve to the same name:
- First file keeps the original cleaned name
- Next files use:
  - `icon_search_2.svg`
  - `icon_search_3.svg`

## Examples

### Good
- `ic_home.svg`
- `login_banner.png`
- `cta_primary_arrow.svg`

### Bad
- `a8f91c2d.png`
- `asset_001.svg`
- `figma_export_77.png`

## Expected Behavior
When downloading assets from Figma MCP:
- inspect metadata first
- resolve the true Figma asset name
- sanitize the name
- save the asset with that resolved name

## Instruction for Agent
Whenever asset download/extraction happens through Figma MCP, enforce real-name preservation automatically.
Never leave extracted assets with meaningless hash filenames if the original Figma name is available.