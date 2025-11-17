# Claude Code Project Guide

## Welcome to the Environment Group Project

This file provides guidance for Claude Code when working with this project. It contains project-specific information, conventions, and best practices.

---

## Project Overview

**Name:** Environment Group Project
**Type:** Educational Static Website
**Purpose:** Interactive presentation on environmental activism and climate change
**Technology Stack:** HTML5, CSS3 (SCSS), JavaScript (jQuery), Bootstrap 3
**Framework:** Canvas Theme v6.5.4 by SemiColonWeb
**Hosting:** GitHub Pages
**URL:** https://doublec98.github.io/Environment-Group-Project/

---

## Quick Start

### Local Development

```bash
# Clone repository
git clone https://github.com/Doublec98/Environment-Group-Project.git
cd Environment-Group-Project

# Start local server
python3 -m http.server 8000
# or
npx http-server -p 8000

# Open browser
# Navigate to http://localhost:8000
```

### Project Structure

```
Environment-Group-Project/
├── index.html              # Main entry point (ONE-PAGE DESIGN)
├── style.css               # Main compiled stylesheet (333 KB)
├── style.scss              # Main SCSS source
├── css/                    # 65+ CSS files (Canvas theme)
├── js/                     # 62 JavaScript files (~13,221 lines)
├── one-page/               # One-page module assets
├── images/                 # Image assets
├── docs/                   # Comprehensive documentation
│   ├── INDEX.md
│   ├── PROJECT_OVERVIEW.md
│   ├── TECHNICAL_ARCHITECTURE.md
│   ├── API_REFERENCE.md
│   ├── BUGS_AND_FIXES.md
│   └── GERMAN_ARTICLE.md
└── patches/                # Bug fix patches
    ├── fix-all-critical.patch
    ├── fix-svg-style.patch
    ├── fix-iframe-duplicate.patch
    ├── remove-google-maps.patch
    ├── fix-modal-responsive.patch
    ├── fix-iframe-sandbox.patch
    └── remove-duplicate-css.sh
```

---

## Key Information for Claude Code

### Architecture

**Pattern:** Module Pattern with SEMICOLON namespace
```javascript
var SEMICOLON = SEMICOLON || {};
SEMICOLON.initialize = { /* methods */ };
SEMICOLON.header = { /* methods */ };
```

**Main JavaScript File:** `js/functions.js` (2,279 lines)
**Main CSS File:** `style.css` (compiled from style.scss)
**Single Page:** All content in `index.html` (517 lines)

### Important Files

1. **index.html** - Single HTML file for entire site
2. **js/functions.js** - Core framework initialization
3. **js/plugins.onepage.js** - One-page smooth scrolling
4. **style.scss** - Main SCSS file
5. **css/bootstrap.css** - Bootstrap 3.3.4 grid system

### Technology Decisions

**Why jQuery 2.1.3?**
- Legacy project from 2022
- Canvas theme requires jQuery
- Known security issues (documented in BUGS_AND_FIXES.md)
- Recommendation: Upgrade to jQuery 3.7.1 (requires testing)

**Why Bootstrap 3?**
- Canvas theme built on Bootstrap 3
- Still functional but outdated
- Bootstrap 5 would require theme rewrite

**Why No Build Process?**
- Simple educational project
- Static hosting on GitHub Pages
- No build tools configured (should be added)

---

## Common Tasks

### Making Changes

#### Editing HTML Content

```bash
# Edit the single index.html file
# Sections are marked with IDs:
# - #wrapper (hero section)
# - #section-about (Mentimeter section)
# - #section-works (PowerPoint section)
```

#### Editing Styles

```bash
# Option 1: Edit SCSS (recommended)
vim style.scss
sass style.scss style.css

# Option 2: Edit CSS directly
vim style.css
# Note: Changes will be lost if SCSS recompiled
```

#### Editing JavaScript

```bash
# Core functionality
vim js/functions.js

# One-page scrolling
vim js/plugins.onepage.js

# Other plugins
vim js/plugins.*.js
```

### Adding New Sections

```html
<!-- 1. Add section to HTML -->
<div id="new-section" class="page-section">
    <div class="container">
        <h2>New Section Title</h2>
        <p>Content here</p>
    </div>
</div>

<!-- 2. Add menu item -->
<li class="menu-item">
    <a href="#" class="menu-link" data-href="#new-section">
        <div>New Section</div>
    </a>
</li>

<!-- 3. Add footer link -->
<li><a href="#" data-scrollto="#new-section" data-easing="easeInOutExpo" data-speed="1250" data-offset="70">New Section</a></li>
```

### Testing Changes

```bash
# Start local server
python3 -m http.server 8000

# Open in browser
# - Chrome DevTools for debugging
# - Test responsive design (toggle device toolbar)
# - Check console for errors
# - Test smooth scrolling navigation
# - Verify all embeds load

# Validate HTML
npx html-validator-cli index.html

# Check accessibility
npx pa11y http://localhost:8000
```

---

## Known Issues & Gotchas

### Critical Issues (Fixed with Patches)

1. **SVG Style Attribute** - Missing closing quote (line 225)
   - Status: ✅ Patched
   - File: patches/fix-svg-style.patch

2. **Duplicate iframe Attribute** - `frameborder="0"frameborder="0"` (line 282)
   - Status: ✅ Patched
   - File: patches/fix-iframe-duplicate.patch

3. **Google Maps API** - Placeholder key "YOUR-API-KEY" (line 509)
   - Status: ✅ Patched (removed)
   - File: patches/remove-google-maps.patch

4. **Modal Width** - Fixed 1220px breaks responsive (line 202)
   - Status: ✅ Patched
   - File: patches/fix-modal-responsive.patch

### Security Issues

1. **Exposed OneDrive AuthKey** - Visible in HTML source
   - Status: 🔧 Requires manual fix
   - Action: Regenerate OneDrive sharing link

2. **Outdated jQuery 2.1.3** - Known CVEs
   - Status: 📋 Documented
   - Action: Upgrade to jQuery 3.7.1 (requires testing)

3. **Insecure iframe Sandbox** - Too many permissions
   - Status: ✅ Patched
   - File: patches/fix-iframe-sandbox.patch

### Performance Issues

1. **No Build Process** - 62 JS files, 65+ CSS files loaded separately
2. **Large File Size** - 39MB total (excessive)
3. **Unused Components** - Canvas theme bloat (shop, blog, events styles)
4. **No Minification** - Assets not optimized

**Recommendation:** Implement Webpack/Vite build process

---

## Code Conventions

### HTML

- **Indentation:** Tabs
- **Attributes:** Double quotes
- **IDs:** Kebab-case (`#section-about`)
- **Classes:** Kebab-case (`.menu-item`)

### CSS/SCSS

- **Indentation:** Tabs or 2 spaces
- **Selectors:** Lowercase, kebab-case
- **Properties:** Alphabetical order preferred
- **Colors:** Hex codes (6 digits)

### JavaScript

- **Style:** jQuery-heavy, ES5 syntax
- **Namespace:** SEMICOLON global object
- **Indentation:** Tabs or 4 spaces
- **Semicolons:** Used consistently
- **Quotes:** Single quotes preferred

### Naming Conventions

```javascript
// Variables: camelCase
var $headerWrap = $('#header-wrap');
var scrollOffset = 100;

// Functions: camelCase
function initializeMenu() { }

// Constants: UPPER_SNAKE_CASE (if used)
var DEFAULT_SPEED = 1000;

// jQuery objects: $ prefix
var $body = $('body');
var $window = $(window);
```

---

## Dependencies

### JavaScript Libraries

| Library | Version | Purpose | Status |
|---------|---------|---------|--------|
| jQuery | 2.1.3 | DOM manipulation | ⚠️ Outdated (2014) |
| Bootstrap | 3.3.4 | Grid system | ⚠️ Outdated (2015) |
| jQuery Validation | 1.19.3 | Form validation | ✅ Current |
| jQuery Form | 4.3.0 | AJAX forms | ✅ Current |
| jQuery Easing | Custom | Animations | ✅ OK |
| jRespond.js | 0.10 | Breakpoints | ✅ OK |

### External Services

1. **Mentimeter** - Interactive polling
   - URL: https://www.mentimeter.com/embed/...
   - Status: ✅ Working

2. **OneDrive** - PowerPoint viewer
   - URL: https://onedrive.live.com/embed/...
   - Status: ⚠️ AuthKey exposed

3. **Climate Clock** - Climate urgency widget
   - URL: https://climateclock.world/widget-v2.js
   - Status: ✅ Working

4. **Google Fonts** - Typography
   - Fonts: Source Sans Pro, Roboto
   - Status: ✅ Working

---

## Data Attributes API

The framework uses data attributes for configuration:

### Smooth Scrolling

```html
<a href="#"
   data-href="#section"
   data-speed="1250"
   data-offset="65"
   data-easing="easeInOutExpo">
   Link
</a>
```

### Responsive Classes

```html
<div data-class-xs="col-12"
     data-class-md="col-6"
     data-class-lg="col-4">
   Content
</div>
```

### Responsive Heights

```html
<div data-height-xs="300"
     data-height-md="400"
     data-height-lg="500">
   Content
</div>
```

---

## Responsive Breakpoints

```scss
// Breakpoints
$screen-xs: 0;
$screen-sm: 576px;
$screen-md: 768px;
$screen-lg: 992px;
$screen-xl: 1200px;

// Usage
@media (min-width: $screen-md) {
    // Tablet and up
}

@media (min-width: $screen-lg) {
    // Desktop
}
```

**jRespond Breakpoints:**
```javascript
{
    smallest: 0-575px,
    handheld: 576-767px,
    tablet: 768-991px,
    laptop: 992-1199px,
    desktop: 1200px+
}
```

---

## Git Workflow

### Branch Strategy

- **Main Branch:** `main` (production)
- **Development Branch:** `claude/project-analysis-docs-01VFiY467drFJNqoVhqVJ2EJ`
- **Feature Branches:** Not currently used

### Commit Messages

Follow conventional commit format:

```bash
# Format
<type>(<scope>): <description>

# Examples
fix(html): Fix SVG style attribute syntax error
feat(docs): Add comprehensive project documentation
refactor(css): Make modal responsive across screen sizes
docs(readme): Update installation instructions
chore(patches): Add bug fix patches
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation
- `style`: Formatting
- `refactor`: Code restructuring
- `test`: Tests
- `chore`: Maintenance

### Pushing Changes

```bash
# Check status
git status

# Stage changes
git add .

# Commit with message
git commit -m "fix(html): Apply critical bug fixes"

# Push to branch
git push -u origin claude/project-analysis-docs-01VFiY467drFJNqoVhqVJ2EJ
```

---

## Testing Guidelines

### Manual Testing Checklist

- [ ] Page loads without console errors
- [ ] Hero section video plays
- [ ] Text rotator animates
- [ ] Smooth scrolling navigation works
- [ ] Mobile menu opens/closes
- [ ] Mentimeter embed loads
- [ ] PowerPoint modal opens
- [ ] PowerPoint presentation displays
- [ ] Climate Clock widget appears
- [ ] Footer links work
- [ ] Responsive on mobile (< 768px)
- [ ] Responsive on tablet (768-1024px)
- [ ] Responsive on desktop (> 1024px)

### Browser Testing

- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)
- Mobile Safari (iOS)
- Chrome Mobile (Android)

### Performance Testing

```bash
# Lighthouse audit
npx lighthouse http://localhost:8000 --view

# Key metrics to check:
# - First Contentful Paint < 2s
# - Largest Contentful Paint < 4s
# - Total Blocking Time < 300ms
# - Cumulative Layout Shift < 0.1
```

---

## Deployment

### GitHub Pages Setup

1. Repository settings → Pages
2. Source: Branch `main`
3. Folder: `/` (root)
4. Custom domain: Optional

### Deployment Process

```bash
# 1. Make changes on development branch
git checkout claude/project-analysis-docs-01VFiY467drFJNqoVhqVJ2EJ

# 2. Test locally
python3 -m http.server 8000

# 3. Commit and push
git add .
git commit -m "feat: Add new feature"
git push

# 4. Create pull request to main
# 5. Review and merge
# 6. GitHub Pages auto-deploys
```

**Live Site:** https://doublec98.github.io/Environment-Group-Project/

---

## Performance Optimization Recommendations

### Priority 1 (Quick Wins)

1. **Enable Gzip Compression**
   - Add `.htaccess` (if Apache) or configure server
   - Reduce file sizes by ~70%

2. **Minify CSS/JS**
   ```bash
   npm install -g cssnano terser
   cssnano style.css style.min.css
   terser js/functions.js -o js/functions.min.js
   ```

3. **Optimize Images**
   ```bash
   npm install -g imagemin-cli
   imagemin images/* --out-dir=images/
   ```

### Priority 2 (Moderate Effort)

4. **Remove Unused CSS**
   ```bash
   npm install -g purgecss
   purgecss --css style.css --content index.html --output style.purged.css
   ```

5. **Bundle JavaScript**
   - Combine 62 JS files into 1 bundle
   - Use Webpack or Rollup

6. **Lazy Load Images**
   - Already supported (`.lazy` class)
   - Ensure implementation is active

### Priority 3 (Long-term)

7. **Implement Build Process**
   - Webpack/Vite configuration
   - Automated minification
   - Source maps

8. **Upgrade Dependencies**
   - jQuery 2.1.3 → 3.7.1
   - Bootstrap 3.3.4 → 5.3.x (requires rewrite)

9. **Remove Canvas Theme**
   - Extract only needed components
   - Custom lightweight build

---

## Security Best Practices

### Content Security Policy

Add to `<head>`:

```html
<meta http-equiv="Content-Security-Policy" content="
    default-src 'self';
    script-src 'self' 'unsafe-inline' 'unsafe-eval'
        https://cdnjs.cloudflare.com
        https://maxcdn.bootstrapcdn.com
        https://climateclock.world;
    style-src 'self' 'unsafe-inline'
        https://fonts.googleapis.com
        https://maxcdn.bootstrapcdn.com;
    font-src 'self' https://fonts.gstatic.com;
    img-src 'self' data: https:;
    frame-src https://www.mentimeter.com https://onedrive.live.com;
">
```

### HTTPS Enforcement

Ensure all resources use HTTPS:
```html
<!-- BAD -->
<script src="http://example.com/script.js"></script>

<!-- GOOD -->
<script src="https://example.com/script.js"></script>
```

### API Key Management

- Never commit API keys to repository
- Use environment variables (if backend added)
- Restrict API keys by domain
- Rotate keys regularly

---

## Troubleshooting

### Common Issues

**Issue:** Smooth scrolling not working
```javascript
// Check if one-page-menu class exists
$('.one-page-menu').length > 0

// Verify data-href attributes
$('[data-href]').length > 0

// Check jQuery is loaded
typeof jQuery !== 'undefined'
```

**Issue:** Modal not opening
```javascript
// Check Bootstrap is loaded
typeof $.fn.modal !== 'undefined'

// Check modal ID matches
$('#myModal').length > 0

// Verify data-toggle attribute
$('[data-toggle="modal"]').length > 0
```

**Issue:** Video not playing
```html
<!-- Ensure video attributes are correct -->
<video preload="auto" loop autoplay muted>
    <!-- Note: autoplay requires muted -->
</video>
```

**Issue:** Console errors
```bash
# Common errors:

# 1. Google Maps API error
# Solution: Apply remove-google-maps.patch

# 2. jQuery not defined
# Solution: Ensure jQuery loads before other scripts

# 3. Uncaught TypeError
# Solution: Check element exists before manipulating
```

---

## Documentation

### Available Documentation

1. **INDEX.md** - Documentation index and navigation
2. **PROJECT_OVERVIEW.md** - Project summary and features
3. **TECHNICAL_ARCHITECTURE.md** - Deep dive into code architecture
4. **API_REFERENCE.md** - Complete API documentation
5. **BUGS_AND_FIXES.md** - Bug reports and patches
6. **GERMAN_ARTICLE.md** - 2000-word German article about project
7. **CLAUDE.md** - This file

### Quick Links

- [Project Repository](https://github.com/Doublec98/Environment-Group-Project)
- [Live Site](https://doublec98.github.io/Environment-Group-Project/)
- [Canvas Theme Docs](https://themes.semicolonweb.com/html/canvas/documentation.html)
- [jQuery API](https://api.jquery.com/)
- [Bootstrap 3 Docs](https://getbootstrap.com/docs/3.3/)

---

## Contact & Support

**School:** Liceo Sesto Properzio
**Class:** 5CL - Team 3
**Repository:** https://github.com/Doublec98/Environment-Group-Project
**Issues:** https://github.com/Doublec98/Environment-Group-Project/issues

---

## License

Apache License 2.0

See LICENSE file for full text.

---

## Changelog

### 2025-11-17 - Comprehensive Analysis & Documentation
- ✅ Deep project analysis completed
- ✅ Comprehensive documentation created
- ✅ 17 bugs identified and documented
- ✅ 7 patch files created
- ✅ German article written (2000 words)
- ✅ CLAUDE.md created

### 2022 - Original Development
- Initial project created by 5CL Team 3
- One-page environmental activism website
- Integration of Mentimeter, OneDrive, Climate Clock
- 50+ commits

---

**Last Updated:** 2025-11-17
**Maintainer:** Claude Code Analysis
**Status:** Active Development
