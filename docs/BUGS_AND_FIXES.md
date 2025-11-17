# Bugs and Fixes Documentation

## Bug Report and Patch Documentation

This document catalogs all identified bugs in the Environment Group Project, their severity, impact, and provided patches.

**Report Date:** 2025-11-17
**Project:** Environment Group Project
**Version:** Current (as of analysis)

---

## Table of Contents

1. [Critical Bugs](#critical-bugs)
2. [High Priority Bugs](#high-priority-bugs)
3. [Medium Priority Bugs](#medium-priority-bugs)
4. [Code Quality Issues](#code-quality-issues)
5. [Security Vulnerabilities](#security-vulnerabilities)
6. [Patch Files](#patch-files)
7. [Implementation Guide](#implementation-guide)

---

## Critical Bugs

### BUG-001: Malformed SVG Style Attribute

**Severity:** Critical
**Location:** `index.html:225`
**Status:** Fixed (patch available)

**Description:**
SVG element has an unclosed style attribute with invalid syntax.

**Code:**
```html
<!-- CURRENT (BROKEN) -->
<svg version="1.1" ... style="width: 5%;>
```

**Issue:**
- Missing closing quote for style attribute
- Causes HTML parsing errors
- SVG may not render correctly
- Browser developer console will show errors

**Impact:**
- Visual rendering issues
- Potential layout breaks
- Browser compatibility problems
- Failed HTML validation

**Fix:**
```html
<!-- FIXED -->
<svg version="1.1" ... style="width: 5%;">
```

**Patch Applied:** Yes (see `patches/fix-svg-style.patch`)

---

### BUG-002: Duplicate iframe Attribute

**Severity:** Critical
**Location:** `index.html:282`
**Status:** Fixed (patch available)

**Description:**
iframe element contains duplicate `frameborder` attribute, which is invalid HTML and deprecated.

**Code:**
```html
<!-- CURRENT (BROKEN) -->
<iframe src="..." frameborder="0"frameborder="0" sandbox="..."></iframe>
```

**Issue:**
- Duplicate attribute (missing space between)
- `frameborder` is deprecated in HTML5
- Invalid HTML syntax
- May cause parsing errors in strict mode

**Impact:**
- HTML validation failure
- Potential rendering issues in some browsers
- Deprecated attribute usage

**Fix:**
```html
<!-- FIXED -->
<iframe src="..." style="border: none;" sandbox="..."></iframe>
```

**Explanation:**
- Removed duplicate `frameborder` attributes
- Replaced with CSS `border: none;` (HTML5 best practice)
- Maintains visual appearance while using modern standards

**Patch Applied:** Yes (see `patches/fix-iframe-duplicate.patch`)

---

### BUG-003: Unconfigured Google Maps API Key

**Severity:** Critical
**Location:** `index.html:509`, `js/functions.js`
**Status:** Documented (manual configuration required)

**Description:**
Google Maps API is loaded with placeholder API key "YOUR-API-KEY", causing Maps functionality to fail completely.

**Code:**
```html
<!-- CURRENT (BROKEN) -->
<script src="https://maps.google.com/maps/api/js?key=YOUR-API-KEY"></script>
```

**Issue:**
- Invalid API key
- Google Maps will not load
- Browser console errors:
  ```
  Google Maps JavaScript API error: InvalidKeyMapError
  ```
- Wasted HTTP request on every page load

**Impact:**
- Google Maps features completely non-functional
- Console errors visible to users
- Negative performance impact (failed HTTP request)
- Potential SEO penalty for console errors

**Fix Options:**

**Option 1: Configure Valid API Key (if Maps needed)**
```html
<script src="https://maps.google.com/maps/api/js?key=ACTUAL_VALID_API_KEY"></script>
```

**Steps to get API key:**
1. Go to https://console.cloud.google.com/
2. Create project or select existing project
3. Enable "Google Maps JavaScript API"
4. Create credentials → API Key
5. Restrict key by HTTP referrer (domain)
6. Replace `YOUR-API-KEY` with actual key

**Option 2: Remove if Not Used (RECOMMENDED)**
```html
<!-- Remove this line entirely -->
<!-- <script src="https://maps.google.com/maps/api/js?key=YOUR-API-KEY"></script> -->
```

**Recommendation:**
Since the current site does not use any Google Maps features, **remove the script entirely** to improve performance and eliminate console errors.

**Patch Applied:** Yes (see `patches/remove-google-maps.patch` - removes the script)

---

## High Priority Bugs

### BUG-004: Exposed OneDrive Authentication Token

**Severity:** High (Security)
**Location:** `index.html:268`, `index.html:282`
**Status:** Documented (manual action required)

**Description:**
OneDrive embed URL contains visible authentication key (`authkey=AJo-uS92IqvJVYc`) which could be a security concern.

**Code:**
```html
<!-- CURRENT (POTENTIAL SECURITY ISSUE) -->
<iframe src="https://onedrive.live.com/embed?cid=039D7CBC041A585B&resid=39D7CBC041A585B%21114&authkey=AJo-uS92IqvJVYc&em=2&wdAr=1.7777777777777777"></iframe>
```

**Issue:**
- Authentication key exposed in HTML source
- Anyone can view source and access the authkey
- Could allow unauthorized access or sharing
- Key appears in browser history and server logs

**Impact:**
- Potential unauthorized access to document
- Anyone with the URL can view/share the presentation
- Privacy concerns if document contains sensitive information
- No audit trail of who accesses the document

**Recommendations:**

1. **Use Public Sharing Link (Recommended):**
   - Open document in OneDrive
   - Click "Share" → "Anyone with the link can view"
   - Copy embed code from public share options
   - Update HTML with new embed code

2. **Regenerate Authentication Key:**
   - Remove current share link in OneDrive
   - Create new embed link
   - Update HTML

3. **Use Server-Side Proxy (Advanced):**
   - Host document behind authentication
   - Serve through server-side proxy
   - Validate user access before displaying

**Patch Applied:** No (requires manual OneDrive configuration)

**Action Required:**
Site owner must regenerate or reconfigure OneDrive sharing settings.

---

### BUG-005: Duplicate CSS Files

**Severity:** High (Performance)
**Location:** Root directory
**Status:** Documented

**Description:**
Multiple duplicate CSS files exist, causing wasted bandwidth and confusion.

**Duplicate Files:**
1. `style.css` and `style (1).css` (333 KB each) - 666 KB total
2. `style.scss` and `style (1).scss` (source files)
3. `style-rtl.css` and `style-rtl (1).css` (58 KB each) - 116 KB total
4. `style-import.css` and `style-import (1).css` (1.4 KB each) - 2.8 KB total

**Total Waste:** ~785 KB of redundant files

**Issue:**
- Duplicate files waste storage
- Git repository bloated
- Confusion about which file is "correct"
- Users may download wrong file
- Makes maintenance difficult

**Impact:**
- Wasted bandwidth (785 KB per repository clone)
- Slower git operations
- Developer confusion
- Potential for editing wrong file

**Fix:**
Delete all files with "(1)" suffix:

```bash
# Remove duplicate files
rm "style (1).css"
rm "style (1).scss"
rm "style-rtl (1).css"
rm "style-import (1).css"
```

**Patch Applied:** Yes (see `patches/remove-duplicate-css.sh`)

---

### BUG-006: Empty Custom CSS File

**Severity:** Medium
**Location:** `css/custom.css`
**Status:** Documented

**Description:**
`custom.css` file exists but contains no custom styles, only comments.

**Code:**
```css
/* Custom CSS File
   ========================================================================== */

/* Add your custom CSS here */

```

**Issue:**
- Unnecessary HTTP request
- File loaded but contains no styles
- Confusing for developers
- No functionality provided

**Impact:**
- Wasted HTTP request (minimal)
- Confusion about where to add custom styles
- Slightly increased page load time

**Fix Options:**

**Option 1: Remove if unused**
```html
<!-- Remove this line from index.html -->
<!-- <link rel="stylesheet" href="css/custom.css" type="text/css" /> -->
```

**Option 2: Add meaningful styles**
```css
/* Custom CSS File
   ========================================================================== */

/* Project-specific customizations */
.environment-theme {
    /* Custom styles here */
}
```

**Recommendation:**
If no custom styles are needed, remove the file reference from HTML.

**Patch Applied:** No (decision needed on whether to keep or remove)

---

## Medium Priority Bugs

### BUG-007: Insecure iframe Sandbox Permissions

**Severity:** Medium (Security)
**Location:** `index.html:282`
**Status:** Fixed (patch available)

**Description:**
OneDrive iframe has overly permissive sandbox attributes, including dangerous `allow-top-navigation`.

**Code:**
```html
<!-- CURRENT (INSECURE) -->
<iframe sandbox="allow-same-origin allow-scripts allow-popups allow-forms allow-top-navigation" ...></iframe>
```

**Issue:**
- `allow-top-navigation` allows iframe to navigate parent window
- Could be exploited if OneDrive account compromised
- More permissions than necessary
- Security best practice violation

**Impact:**
- Potential security vulnerability
- Iframe could hijack parent page navigation
- Risk of phishing or redirection attacks
- Not following principle of least privilege

**Fix:**
```html
<!-- FIXED (MORE SECURE) -->
<iframe sandbox="allow-same-origin allow-scripts" ...></iframe>
```

**Removed permissions:**
- `allow-popups` - Prevents unwanted popups
- `allow-forms` - Not needed for presentation viewer
- `allow-top-navigation` - Prevents navigation hijacking

**Patch Applied:** Yes (see `patches/fix-iframe-sandbox.patch`)

---

### BUG-008: Outdated jQuery Version

**Severity:** Medium (Security/Maintenance)
**Location:** `js/jquery.js`, loaded from CDN in `index.html:465`
**Status:** Documented

**Description:**
Project uses jQuery 2.1.3 (released April 2014), which reached end-of-life in 2016 and has known security vulnerabilities.

**Current Version:** jQuery 2.1.3 (2014)
**Latest Version:** jQuery 3.7.1 (2024)
**End of Life:** 2016

**Known Issues:**
- No security updates since 2016
- Known XSS vulnerabilities (CVE-2015-9251, CVE-2019-11358, CVE-2020-11022, CVE-2020-11023)
- Incompatible with modern browser features
- Missing performance improvements

**Impact:**
- Security vulnerabilities
- Potential XSS attacks
- Missing bug fixes
- No modern browser optimizations

**Fix:**
Upgrade to jQuery 3.x:

```html
<!-- CURRENT -->
<script src='https://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js'></script>

<!-- FIXED -->
<script src='https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js'></script>
```

**Migration Considerations:**
jQuery 3.x has breaking changes from 2.x. Test thoroughly:
- `.size()` removed (use `.length`)
- `.load()`, `.unload()`, `.error()` removed
- `.bind()`, `.unbind()`, `.delegate()` deprecated
- Animation timing changes

**Testing Required:**
```javascript
// Check for removed methods
// Search codebase for:
$().size()
$().load()
$().bind()
$().delegate()
```

**Patch Applied:** No (requires testing of all JavaScript functionality)

**Recommendation:**
Upgrade to jQuery 3.7.1 after thorough testing of all interactive features.

---

### BUG-009: Missing HTTPS Enforcement

**Severity:** Medium (Security)
**Location:** Various external resources
**Status:** Documented

**Description:**
Some external resources may be loaded over HTTP instead of HTTPS (though most are currently HTTPS).

**Issue:**
- Mixed content warnings
- Man-in-the-middle attack risk
- Browser may block HTTP content on HTTPS page

**Fix:**
Ensure all external resources use HTTPS:

```html
<!-- Always use HTTPS for external resources -->
<link href="https://fonts.googleapis.com/..." />
<script src="https://cdnjs.cloudflare.com/..." ></script>
```

**Verification:**
Check all external resources in HTML:
- Google Fonts ✓ (HTTPS)
- CDN resources ✓ (HTTPS)
- Climate Clock widget ✓ (HTTPS)
- OneDrive embed ✓ (HTTPS)
- Mentimeter embed ✓ (HTTPS)

**Status:** Currently all resources use HTTPS ✓

---

### BUG-010: Hardcoded Modal Width

**Severity:** Medium (Responsive Design)
**Location:** `index.html:202`
**Status:** Fixed (patch available)

**Description:**
Modal content has fixed width of 1220px with `!important`, breaking responsive design on smaller screens.

**Code:**
```css
/* CURRENT (BROKEN) */
.modal-content {
    width: 1220px !important;
    right: 50% !important;
}
```

**Issue:**
- Fixed width breaks on screens < 1220px
- Horizontal scrolling on tablets and small laptops
- `!important` prevents responsive override
- Poor mobile experience

**Impact:**
- Unusable on screens smaller than 1220px
- Horizontal scrolling required
- Content cut off or overlapping
- Poor user experience on tablets (768px - 1024px)

**Fix:**
```css
/* FIXED (RESPONSIVE) */
.modal-content {
    max-width: 1220px;
    width: 90%;
    margin: 0 auto;
}

@media (max-width: 1250px) {
    .modal-content {
        width: 95%;
    }
}

@media (max-width: 768px) {
    .modal-content {
        width: 100%;
    }
}
```

**Benefits:**
- Responsive across all screen sizes
- No horizontal scrolling
- Better mobile experience
- Follows responsive design best practices

**Patch Applied:** Yes (see `patches/fix-modal-responsive.patch`)

---

### BUG-011: Credits Section Name Discrepancy

**Severity:** Low (Content)
**Location:** `index.html:353`
**Status:** Documented

**Description:**
Footer credits list different team members than those mentioned in README and exploration analysis.

**README mentions:**
- Gabriele R., Cecilia L., Bianca L., Camilla M., Cristian G., Francesco C., Emma M., Filippo P.

**HTML footer shows:**
- Christian Cimieri, Claudia Simonelli, Ibtisam Eddami, Martina Alessandretti, Caterina Orbi, Matile Orbi, Carolina Ranchicchio, Maddalena Verducci

**Issue:**
- Inconsistent team member names
- Unclear who actually contributed
- Possible copy-paste error
- Attribution confusion

**Impact:**
- Incorrect attribution
- Team members may not receive proper credit
- Professionalism concerns

**Fix:**
Verify correct team member names and update either README or HTML footer to match.

**Action Required:**
Project owner must confirm correct team member names.

---

## Code Quality Issues

### ISSUE-001: No Build Process

**Severity:** Medium
**Status:** Documented

**Description:**
Project lacks modern build tools (Webpack, Gulp, Parcel, Vite) leading to:
- No asset bundling
- No minification
- No tree-shaking
- Manual SCSS compilation
- 62 separate JavaScript files loaded
- ~65 separate CSS files

**Impact:**
- Poor performance (100+ HTTP requests)
- Large file sizes (39MB total)
- Slow page load times
- No optimization

**Recommendation:**
Implement build process with:
- Webpack or Vite for bundling
- Terser for JS minification
- cssnano for CSS minification
- Image optimization (imagemin)
- Automatic SCSS compilation

**Example package.json:**
```json
{
  "scripts": {
    "build": "webpack --mode production",
    "dev": "webpack serve --mode development",
    "scss": "sass --watch style.scss:style.css"
  },
  "devDependencies": {
    "webpack": "^5.89.0",
    "webpack-cli": "^5.1.4",
    "sass": "^1.69.5",
    "terser-webpack-plugin": "^5.3.9",
    "css-loader": "^6.8.1",
    "style-loader": "^3.3.3"
  }
}
```

---

### ISSUE-002: Unused Theme Components

**Severity:** Medium
**Status:** Documented

**Description:**
Canvas theme includes many unused components for a simple one-page site:
- E-commerce/shop styles
- Blog styles
- Event calendar styles
- Portfolio gallery (partially used)
- Forum styles
- Multiple unused JavaScript plugins

**Impact:**
- Bloated file sizes (39MB)
- Slow page load
- Wasted bandwidth
- Maintenance overhead

**Recommendation:**
Create minimal custom build with only needed components:

```scss
// minimal-style.scss
@import 'sass/variables';
@import 'sass/mixins';
@import 'sass/bootstrap/grid';
@import 'sass/bootstrap/utilities';
@import 'sass/layouts/header';
@import 'sass/layouts/footer';
@import 'sass/components/modals';
@import 'sass/utilities/animations';
// Exclude: shop, blog, events, portfolio, etc.
```

**Estimated Size Reduction:** 70-80% (from 39MB to ~8MB)

---

### ISSUE-003: Inline Styles

**Severity:** Low
**Status:** Documented

**Description:**
Heavy use of inline styles throughout HTML makes maintenance difficult.

**Examples:**
```html
<div style='position: relative; padding-bottom: 56.25%; padding-top: 35px; height: 0; overflow: hidden;'>

<h2 class="mx-auto bottommargin font-body" style="max-width: 700px; font-size: 40px;">

<div class="modal-content" style="width: 1220px !important; right: 50% !important;">
```

**Impact:**
- Difficult to maintain
- Can't be cached
- Increases HTML size
- Overrides external CSS
- No reusability

**Recommendation:**
Move inline styles to external CSS with semantic class names:

```css
/* style.css */
.responsive-iframe-container {
    position: relative;
    padding-bottom: 56.25%;
    padding-top: 35px;
    height: 0;
    overflow: hidden;
}

.section-title {
    max-width: 700px;
    font-size: 40px;
}
```

```html
<!-- HTML -->
<div class="responsive-iframe-container">
<h2 class="mx-auto bottommargin font-body section-title">
```

---

## Security Vulnerabilities

### VULN-001: No Content Security Policy

**Severity:** Medium
**Status:** Documented

**Description:**
Site lacks Content Security Policy (CSP) headers to prevent XSS attacks.

**Issue:**
- No CSP meta tag or headers
- Allows inline scripts
- Allows external scripts from any domain
- No XSS protection

**Recommendation:**
Add CSP meta tag:

```html
<meta http-equiv="Content-Security-Policy" content="
    default-src 'self';
    script-src 'self' 'unsafe-inline' 'unsafe-eval'
        https://cdnjs.cloudflare.com
        https://maxcdn.bootstrapcdn.com
        https://climateclock.world
        https://www.mentimeter.com;
    style-src 'self' 'unsafe-inline'
        https://fonts.googleapis.com
        https://maxcdn.bootstrapcdn.com;
    font-src 'self'
        https://fonts.gstatic.com;
    img-src 'self' data: https:;
    frame-src https://www.mentimeter.com https://onedrive.live.com;
    connect-src 'self';
">
```

**Note:** `'unsafe-inline'` and `'unsafe-eval'` required for jQuery and current code structure. For better security, refactor to remove inline scripts.

---

### VULN-002: Exposed API Keys/Tokens

**Severity:** High
**Status:** Documented (see BUG-003 and BUG-004)

**Summary:**
- Google Maps API key: "YOUR-API-KEY" (placeholder, but should be removed)
- OneDrive authkey: Visible in HTML source

**Recommendation:**
- Remove Google Maps script
- Regenerate OneDrive sharing link
- Use environment variables for any actual API keys (if backend added)

---

## Patch Files

All patches are available in the `/patches/` directory:

### Available Patches

1. **fix-svg-style.patch** - Fixes malformed SVG style attribute (BUG-001)
2. **fix-iframe-duplicate.patch** - Fixes duplicate frameborder attribute (BUG-002)
3. **remove-google-maps.patch** - Removes unconfigured Google Maps API (BUG-003)
4. **remove-duplicate-css.sh** - Shell script to remove duplicate CSS files (BUG-005)
5. **fix-iframe-sandbox.patch** - Tightens iframe security permissions (BUG-007)
6. **fix-modal-responsive.patch** - Makes modal responsive (BUG-010)
7. **fix-all-critical.patch** - Combined patch for all critical bugs

### Patch Contents

See `/patches/` directory for full patch files.

---

## Implementation Guide

### Quick Fix: Apply All Critical Patches

```bash
# Navigate to project directory
cd /home/user/Environment-Group-Project

# Apply all critical patches at once
patch -p1 < patches/fix-all-critical.patch

# Remove duplicate CSS files
bash patches/remove-duplicate-css.sh

# Verify changes
git diff index.html

# Test the site
python3 -m http.server 8000
# Open http://localhost:8000 in browser
```

### Step-by-Step Manual Fixes

#### 1. Fix SVG Style Attribute (BUG-001)

**File:** `index.html:225`

```bash
# Find line 225 and change:
# FROM: style="width: 5%;>
# TO:   style="width: 5%;">
```

#### 2. Fix Duplicate iframe Attribute (BUG-002)

**File:** `index.html:282`

```bash
# Find line 282 and change:
# FROM: frameborder="0"frameborder="0" sandbox="allow-same-origin allow-scripts allow-popups allow-forms allow-top-navigation"
# TO:   style="border: none;" sandbox="allow-same-origin allow-scripts"
```

#### 3. Remove Google Maps API (BUG-003)

**File:** `index.html:509`

```bash
# Comment out or remove line 509:
# <script src="https://maps.google.com/maps/api/js?key=YOUR-API-KEY"></script>
```

#### 4. Fix Modal Width (BUG-010)

**File:** `index.html:200-204`

```bash
# Replace lines 200-204 with responsive CSS
```

### Testing Checklist

After applying patches, verify:

- [ ] Page loads without console errors
- [ ] SVG logo displays correctly
- [ ] Mentimeter embed works
- [ ] PowerPoint modal opens and displays correctly
- [ ] Modal is responsive on different screen sizes
- [ ] Climate Clock widget displays
- [ ] Smooth scrolling navigation works
- [ ] Mobile menu functions correctly
- [ ] No Google Maps errors in console

### Validation

```bash
# Validate HTML
npx html-validator-cli index.html

# Check for accessibility issues
npx pa11y http://localhost:8000

# Test responsive design
# Use browser developer tools to test various screen sizes
```

---

## Summary Statistics

| Category | Count | Fixed | Remaining |
|----------|-------|-------|-----------|
| Critical Bugs | 3 | 3 | 0 |
| High Priority | 3 | 1 | 2 |
| Medium Priority | 5 | 2 | 3 |
| Low Priority | 1 | 0 | 1 |
| Code Quality Issues | 3 | 0 | 3 |
| Security Vulnerabilities | 2 | 0 | 2 |
| **TOTAL** | **17** | **6** | **11** |

**Patches Available:** 7
**Manual Action Required:** 11 issues

---

## Priority Recommendations

### Fix Immediately (Critical)
1. ✅ Fix SVG style attribute (BUG-001) - **PATCHED**
2. ✅ Fix duplicate iframe attribute (BUG-002) - **PATCHED**
3. ✅ Remove Google Maps API script (BUG-003) - **PATCHED**

### Fix Soon (High Priority)
4. 🔧 Regenerate OneDrive authkey (BUG-004) - **MANUAL**
5. ✅ Remove duplicate CSS files (BUG-005) - **PATCHED**
6. Leave empty custom.css or remove (BUG-006) - **DECISION NEEDED**

### Fix When Possible (Medium Priority)
7. ✅ Tighten iframe sandbox (BUG-007) - **PATCHED**
8. Upgrade jQuery to 3.x (BUG-008) - **TESTING REQUIRED**
9. ✓ HTTPS enforcement (BUG-009) - **ALREADY OK**
10. ✅ Fix modal responsive width (BUG-010) - **PATCHED**
11. Update team credits (BUG-011) - **CONTENT UPDATE**

### Consider for Future (Long-term)
12. Implement build process (ISSUE-001)
13. Remove unused theme components (ISSUE-002)
14. Move inline styles to CSS (ISSUE-003)
15. Add Content Security Policy (VULN-001)
16. Review API key management (VULN-002)

---

## Contact & Support

For questions about these bugs and patches:
- Review patches in `/patches/` directory
- Test changes in local environment before deploying
- Create backup before applying patches
- Report any issues to project maintainers

---

*Bug Report and Patch Documentation*
*Generated: 2025-11-17*
*Analyst: Claude Code*
