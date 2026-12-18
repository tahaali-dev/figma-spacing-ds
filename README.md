# Spacing-DS for Figma

Turn repeated spacing in an existing Figma Design file into variables with Claude Code. Review the proposed names, aliases and target layers before Claude edits the file.

For example, if four product cards use a 16 px gap, Claude can propose this chain in the `Brand` collection.

| Layer | Variable | Value or alias |
| --- | --- | --- |
| Contextual (Jumping) | `Card Gap` | → `Gap/sm` |
| Semantic | `Gap/sm` | → `Scale/400` |
| Scale | `Scale/400` | 16 px |

A mobile card with a different gap gets a separate proposal if the design supports it. A one-off 7 px gap stays unchanged.

## Quick start

You need [Claude Code](https://code.claude.com/docs/en/skills) and a connected [Figma MCP server](https://developers.figma.com/docs/figma-mcp-server/). Inspection requires file access. Creating aliases and applying bindings requires edit permission and MCP tools that support those operations.

```sh
git clone https://github.com/tech-hexcode/figma-spacing-ds.git
cd figma-spacing-ds
claude
```

Inside Claude Code, replace the placeholder with your Figma Design link.

```text
/Spacing-DS <figma-file-link>
```

The first response should be a read-only audit. Choose **A** to continue to the named next step, **B** to revise, or **C** to stop. You can also invoke the skill directly with `/spacing-ds`.

## Use it in other projects

From the cloned folder, choose one installation scope on macOS or Linux.

| Scope | Command |
| --- | --- |
| All your projects | `sh install.sh --user` |
| One existing project | `sh install.sh --project "/path/to/project"` |

The installer copies only the [skill](.claude/skills/spacing-ds/SKILL.md) and the [mixed-case shortcut](.claude/commands/Spacing-DS.md). It leaves identical files alone and stops before overwriting local changes. You can also copy those two files manually, preserving their paths under `~/.claude/` or your project's `.claude/` folder.

## What you approve

| Phase | What Claude does |
| --- | --- |
| 1. Inspect | Inventory pages, layouts, existing variables and repeated values. |
| 2. Plan | Show proposed tokens, resolved values, target properties and exclusions. |
| 3. Create Scale | Create or reuse the approved collection and 16 primitive values. |
| 4. Create Semantic | Verify 28 aliases for padding, gaps, border widths and corner radii. |
| 5. Create Jumping Variables | Add approved names for recurring design roles. |
| 6. Apply | Bind approved properties whose resolved values match the original design. |
| 7. Verify | Check aliases, bindings and geometry, then report changes and skipped properties. |

The skill asks for approval between phases. It uses only layouts present in the file and leaves typography, colours and effects alone. If a property changes after approval or a tool cannot verify a write, the workflow pauses for review.

See the [full spacing tables and workflow](.claude/skills/spacing-ds/SKILL.md) for the exact mappings.
