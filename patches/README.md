# Patches Directory

This directory contains patch files for fixing bugs identified in the Environment Group Project.

## Available Patches

### Critical Bugs

1. **fix-svg-style.patch**
   - Fixes: BUG-001 (Malformed SVG style attribute)
   - File: index.html line 225
   - Changes: Adds missing closing quote to style attribute

2. **fix-iframe-duplicate.patch**
   - Fixes: BUG-002 (Duplicate frameborder attribute)
   - File: index.html line 282
   - Changes: Removes duplicate frameborder, uses CSS border: none

3. **remove-google-maps.patch**
   - Fixes: BUG-003 (Unconfigured Google Maps API)
   - File: index.html line 509
   - Changes: Comments out Google Maps API script with placeholder key

### Security Fixes

4. **fix-iframe-sandbox.patch**
   - Fixes: BUG-007 (Insecure iframe sandbox permissions)
   - File: index.html line 282
   - Changes: Tightens sandbox permissions, removes allow-top-navigation

### Responsive Design

5. **fix-modal-responsive.patch**
   - Fixes: BUG-010 (Hardcoded modal width)
   - File: index.html lines 200-204
   - Changes: Makes modal responsive with max-width and media queries

### Cleanup Scripts

6. **remove-duplicate-css.sh**
   - Fixes: BUG-005 (Duplicate CSS files)
   - Files: style (1).css, style (1).scss, etc.
   - Changes: Removes all duplicate CSS files

### Combined Patches

7. **fix-all-critical.patch**
   - Fixes: All critical bugs at once
   - Combined patch of BUG-001, BUG-002, BUG-003, BUG-010

## How to Apply Patches

### Option 1: Apply All Critical Patches at Once

```bash
cd /home/user/Environment-Group-Project
patch -p1 < patches/fix-all-critical.patch
```

### Option 2: Apply Individual Patches

```bash
cd /home/user/Environment-Group-Project

# Fix SVG style
patch -p1 < patches/fix-svg-style.patch

# Fix iframe duplicate
patch -p1 < patches/fix-iframe-duplicate.patch

# Remove Google Maps
patch -p1 < patches/remove-google-maps.patch

# Fix modal responsive
patch -p1 < patches/fix-modal-responsive.patch

# Fix iframe sandbox
patch -p1 < patches/fix-iframe-sandbox.patch
```

### Option 3: Remove Duplicate CSS Files

```bash
cd /home/user/Environment-Group-Project
bash patches/remove-duplicate-css.sh
```

## Verification

After applying patches:

```bash
# Check what changed
git diff index.html

# Verify HTML syntax
npx html-validator-cli index.html

# Test locally
python3 -m http.server 8000
# Open http://localhost:8000 in browser
```

## Testing Checklist

- [ ] Page loads without errors
- [ ] SVG PowerPoint logo displays
- [ ] Mentimeter embed works
- [ ] PowerPoint modal opens correctly
- [ ] Modal is responsive (test on different screen sizes)
- [ ] No Google Maps errors in console
- [ ] Climate Clock widget appears
- [ ] Navigation smooth scrolling works

## Rollback

If you need to undo patches:

```bash
# Revert all changes
git checkout index.html

# Or use patch -R to reverse individual patches
patch -R -p1 < patches/fix-svg-style.patch
```

## Additional Notes

- Always backup files before applying patches
- Test thoroughly after applying patches
- Some bugs require manual fixes (see BUGS_AND_FIXES.md)
- Patches generated: 2025-11-17

## Support

For detailed bug information, see:
- `/docs/BUGS_AND_FIXES.md` - Complete bug documentation
- `/docs/PROJECT_OVERVIEW.md` - Project overview
- `/docs/TECHNICAL_ARCHITECTURE.md` - Technical details

## Patch Format

All patches use unified diff format and can be applied with the standard `patch` command.

```bash
# General syntax
patch [options] < patchfile

# Common options
-p1     # Strip first directory level from paths
-R      # Reverse/undo patch
--dry-run  # Test without applying
```
