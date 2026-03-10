# Clawd Extensions

Custom skills, agents, and scripts for Clawdbot.

## Overview

This repository contains custom extensions created for Clawdbot, including:

- **Skills**: Reusable capabilities that extend Clawdbot's functionality
- **Scripts**: Automation scripts for various tasks
- **Agents**: Specialized agent configurations

## Repository Structure

```
clawd-extensions/
├── dedao-course-organizer/          # Skill for organizing Dedao courses
│   ├── SKILL.md                     # Skill documentation
│   └── scripts/
│       └── copy_to_obsidian.sh      # Course organization script
├── dedao-course-organizer.skill     # Packaged skill file
└── README.md                        # This file
```

## Skills

### dedao-course-organizer

Organize Dedao (得到) course materials from GitHub repositories into Obsidian vault with consistent naming structure.

**Features:**
- Automatically copies and renames course files
- Standardizes naming pattern: `数字｜标题 - 得到APP.md`
- Integrates with existing Obsidian vault structure
- Safe operation (copies, doesn't delete originals)

**Usage:**
```bash
cd dedao-course-organizer/scripts
./copy_to_obsidian.sh <source_materials_dir> "<course_name>"
```

**Example:**
```bash
./copy_to_obsidian.sh \
  "/Users/tinyfox/Projects/clawd-workspace/majiangbo-political-economic-reference-2026/materials" \
  "得到 - 马江博·政经参考（2026）"
```

## Installation

### Installing Skills

To install a skill from this repository:

1. Download the `.skill` file
2. Install via Clawdhub:
   ```bash
   clawdhub install /path/to/skill.skill
   ```

Or manually copy the skill directory to:
```
~/.clawdbot/skills/
```

### Using Scripts

Scripts can be executed directly from their respective skill directories:
```bash
bash ~/.clawdbot/skills/<skill-name>/scripts/<script-name>.sh
```

## Development

### Creating New Skills

Skills in this repository follow the standard Clawdbot skill structure:

```
skill-name/
├── SKILL.md              # Required: Skill metadata and documentation
├── scripts/              # Optional: Executable scripts
├── references/           # Optional: Reference documentation
└── assets/               # Optional: Templates and assets
```

### Skill Packaging

To package a skill for distribution:
```bash
python3 /opt/homebrew/lib/node_modules/clawdbot/skills/skill-creator/scripts/package_skill.py \
  <skill-directory> \
  <output-directory>
```

## Repository Metadata

- **Created**: 2026-03-10
- **Purpose**: Personal Clawdbot extensions and automation scripts
- **License**: Personal use only

## Contributing

This is a personal repository for custom Clawdbot extensions. Feel free to fork and adapt for your own use.

---

**Maintainer**: @syrangg813s7vi-web
**Clawdbot Version**: Latest
**Documentation**: https://docs.clawd.bot
