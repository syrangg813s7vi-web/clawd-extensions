#!/bin/bash

# Script to copy Dedao course materials to Obsidian vault with proper naming
# Usage: copy_to_obsidian.sh <source_dir> <target_course_name>

set -e

SOURCE_DIR="$1"
TARGET_COURSE_NAME="$2"

if [ -z "$SOURCE_DIR" ] || [ -z "$TARGET_COURSE_NAME" ]; then
    echo "Usage: $0 <source_dir> <target_course_name>"
    echo "Example: $0 /path/to/course/materials '得到 - 马江博·政经参考（2026）'"
    exit 1
fi

# Default Obsidian vault path
VAULT_BASE="/Users/tinyfox/Documents/Obsidian Vault/02 Source Materials/Videos"
TARGET_DIR="$VAULT_BASE/$TARGET_COURSE_NAME"

# Create target directory
echo "Creating target directory: $TARGET_DIR"
mkdir -p "$TARGET_DIR"

# Copy and rename files
echo "Copying and renaming files..."
for file in "$SOURCE_DIR"/*.md; do
    [ -e "$file" ] || continue

    filename=$(basename "$file")

    # Extract number and title (format: 001.title.md or number.title.md)
    if [[ $filename =~ ^([0-9]+)\.(.+)\.md$ ]]; then
        num="${BASH_REMATCH[1]}"
        title="${BASH_REMATCH[2]}"

        # Create new filename: number｜title - 得到APP.md
        new_filename="${num}｜${title} - 得到APP.md"

        # Copy file
        cp "$file" "$TARGET_DIR/$new_filename"
        echo "  ✓ $filename -> $new_filename"
    else
        # For files that don't match the pattern (like combined files)
        # Just add " - 得到APP.md" suffix
        new_filename="${filename%.md} - 得到APP.md"
        cp "$file" "$TARGET_DIR/$new_filename"
        echo "  ✓ $filename -> $new_filename"
    fi
done

# Count files
file_count=$(ls -1 "$TARGET_DIR" | wc -l)
echo ""
echo "✅ Done! Copied $file_count files to:"
echo "   $TARGET_DIR"
