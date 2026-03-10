---
name: dedao-course-organizer
description: "Organize Dedao (得到) course materials from GitHub repositories into Obsidian vault with consistent naming structure. Use when user has downloaded Dedao course materials (Markdown files) and wants to organize them into their Obsidian vault following the established course structure. Triggers for downloading new Dedao courses from GitHub, reorganizing existing course materials, or migrating course content to Obsidian vault with standardized naming."
---

# Dedao Course Organizer

Organize Dedao course materials into Obsidian vault with consistent naming structure matching existing courses.

## Quick Start

For immediate organization of a newly downloaded course:

```bash
cd /Users/tinyfox/.clawdbot/skills/dedao-course-organizer/scripts
./copy_to_obsidian.sh <source_materials_dir> "<course_name>"
```

Example:
```bash
./copy_to_obsidian.sh "/Users/tinyfox/Projects/clawd-workspace/majiangbo-political-economic-reference-2026/materials" "得到 - 马江博·政经参考（2026）"
```

## Course Structure

All Dedao courses in Obsidian follow this structure:

**Location**: `/Users/tinyfox/Documents/Obsidian Vault/02 Source Materials/Videos/`

**Naming Pattern**: `<number>｜<title> - 得到APP.md`

Examples:
- `01｜根源——为什么说绝大部分青春期问题，都是家庭问题？ - 得到APP.md`
- `002｜专属福利｜已购同学领取《大势与抉择：关键趋势20讲》 - 得到APP.md`

**Key Characteristics**:
- Number preserves original ordering (001, 002, etc.)
- Title separator uses full-width `｜` character
- Suffix includes ` - 得到APP.md` for easy filtering
- Combined files (合集) use same suffix pattern

## Workflow

### 1. Download Course Materials

Clone or download course repository to workspace:
```bash
cd /Users/tinyfox/Projects/clawd-workspace
git clone <repo_url>
```

### 2. Locate Materials Directory

Course materials are typically in a `materials/` subdirectory:
```bash
ls /Users/tinyfox/Projects/clawd-workspace/<course_name>/materials
```

### 3. Run Organization Script

Use the bundled script to copy and rename files:
```bash
cd /Users/tinyfox/.clawdbot/skills/dedao-course-organizer/scripts
./copy_to_obsidian.sh <source_dir> "<target_course_name>"
```

Parameters:
- `source_dir`: Full path to course materials directory containing .md files
- `target_course_name`: Course folder name (will be created in Obsidian vault)

### 4. Verify in Obsidian

Open Obsidian and verify:
- Course folder appears under `02 Source Materials/Videos/`
- All files renamed with proper suffix
- File count matches original materials

## Script Behavior

The `copy_to_obsidian.sh` script automatically:

1. **Creates target directory** in Obsidian vault
2. **Renames files** to match standard pattern:
   - `001.title.md` → `001｜title - 得到APP.md`
   - `合集.md` → `合集 - 得到APP.md`
3. **Preserves content** (copies, doesn't move)
4. **Reports progress** showing each file transformation

## Reference: Existing Courses

To understand the expected structure, examine existing courses:

```bash
# List all Dedao courses
ls -la "/Users/tinyfox/Documents/Obsidian Vault/02 Source Materials/Videos/得到 -"*

# View example course structure
ls -la "/Users/tinyfox/Documents/Obsidian Vault/02 Source Materials/Videos/得到 - 陈行甲课程"
```

## Troubleshooting

**Wrong directory**: Ensure source path points to materials subdirectory, not repo root

**Permission denied**: Make script is executable:
```bash
chmod +x /Users/tinyfox/.clawdbot/skills/dedao-course-organizer/scripts/copy_to_obsidian.sh
```

**Vault path changes**: If Obsidian vault location changes, update `VAULT_BASE` in script

## Resources

### scripts/copy_to_obsidian.sh

Bash script that handles file copying and renaming. Can be executed standalone or invoked by Codex during course organization tasks.

**Key features**:
- Validates input parameters
- Creates target directory if needed
- Handles both numbered lessons and special files (合集)
- Provides progress feedback
- Safe operation (copies, doesn't delete originals)
