#!/bin/bash
# Script to remove duplicate CSS files from Environment Group Project
# Bug BUG-005: Duplicate CSS Files

echo "Removing duplicate CSS files..."

# Check if files exist before removing
if [ -f "style (1).css" ]; then
    rm "style (1).css"
    echo "✓ Removed: style (1).css"
else
    echo "✗ Not found: style (1).css"
fi

if [ -f "style (1).scss" ]; then
    rm "style (1).scss"
    echo "✓ Removed: style (1).scss"
else
    echo "✗ Not found: style (1).scss"
fi

if [ -f "style-rtl (1).css" ]; then
    rm "style-rtl (1).css"
    echo "✓ Removed: style-rtl (1).css"
else
    echo "✗ Not found: style-rtl (1).css"
fi

if [ -f "style-import (1).css" ]; then
    rm "style-import (1).css"
    echo "✓ Removed: style-import (1).css"
else
    echo "✗ Not found: style-import (1).css"
fi

echo ""
echo "Duplicate file removal complete!"
echo "Approximate space saved: ~785 KB"
