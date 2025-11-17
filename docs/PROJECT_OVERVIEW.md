# Environment Group Project - Complete Overview

## Project Information

**Project Name:** Environment Group Project
**Organization:** Liceo Sesto Properzio - Class 5CL - Team 3
**Purpose:** Educational research project on Environmental Problems and Activism
**Type:** Static HTML/CSS/JavaScript Website
**License:** Apache License 2.0
**Live Site:** https://doublec98.github.io/Environment-Group-Project/
**Repository:** https://github.com/Doublec98/Environment-Group-Project
**Project Size:** 39MB
**Commits:** 50+

---

## Executive Summary

This project is an interactive, one-page educational website designed to raise awareness about environmental activism and climate change. Created by students from Liceo Sesto Properzio's 5CL class, it combines modern web technologies with engaging content delivery methods including embedded polls, presentations, and real-time climate data.

The website features:
- Smooth single-page scrolling navigation
- Interactive Mentimeter polling integration
- Embedded PowerPoint presentations via OneDrive
- Climate Clock widget showing real-time climate urgency metrics
- Responsive design supporting all device sizes
- Animated hero section with dynamic text

---

## Technology Stack

### Core Technologies
- **HTML5** - Modern semantic markup
- **CSS3** - Advanced styling with animations
- **JavaScript ES6+** - Interactive functionality
- **jQuery 2.1.3** - DOM manipulation framework
- **Bootstrap 3.3.4** - Responsive grid system
- **SCSS/SASS** - CSS preprocessing

### JavaScript Libraries
- jQuery Validation Plugin v1.19.3
- jQuery Form Plugin v4.3.0
- jQuery Easing (custom)
- jRespond.js v0.10
- Intersection Observer API
- Chart.js

### UI Framework
- **Canvas Theme v6.5.4** by SemiColonWeb
- Modular SASS architecture
- Pre-built responsive components

### External Services
- **Mentimeter** - Interactive audience polling
- **OneDrive** - PowerPoint presentation hosting
- **Climate Clock** - Real-time climate data widget
- **Google Fonts** - Typography (Source Sans Pro, Roboto)
- **Google Maps API** - Map integration (currently unconfigured)

### Font Systems
- Simple-Line-Icons
- ET-Line Icons
- Font Awesome style icons

---

## Project Structure

```
Environment-Group-Project/
├── index.html                  # Main entry point (17.2 KB)
├── _config.yml                 # Jekyll configuration
├── LICENSE                     # Apache 2.0 License
├── README.md                   # Project documentation
├── style.scss                  # Master SCSS stylesheet
├── style.css                   # Compiled CSS (333 KB)
├── style-rtl.css              # Right-to-left language support
├── style-import.css           # Import stylesheet
│
├── css/                        # 65+ CSS files
│   ├── bootstrap.css          # Bootstrap framework
│   ├── custom.css             # Custom styles
│   ├── colors.php             # Dynamic color generation
│   ├── dark.css               # Dark theme variant
│   ├── animate.css            # Animation library
│   ├── fonts.css              # Font definitions
│   ├── font-icons.css         # Icon styles
│   ├── magnific-popup.css     # Lightbox styling
│   ├── swiper.css             # Slider framework
│   ├── calendar.css           # Calendar widget
│   ├── components/            # Pre-built component styles
│   ├── imports/               # SCSS imports
│   └── fonts/                 # Font files (WOFF, TTF, SVG, EOT)
│
├── js/                         # 62 JavaScript files (~13,221 lines)
│   ├── jquery.js              # jQuery library
│   ├── functions.js           # Main framework (2,279 lines)
│   ├── plugins.min.js         # Minified plugin bundle
│   ├── plugins.js             # Full plugins source
│   ├── plugins.onepage.js     # One-page scrolling
│   ├── plugins.linkscroll.js  # Link scrolling
│   ├── plugins.animations.js  # Animation framework
│   ├── plugins.carousel.js    # Carousel/slider
│   ├── plugins.counter.js     # Number counter
│   ├── plugins.textrotator.js # Text rotation effect
│   ├── plugins.gmap.js        # Google Maps integration
│   ├── plugins.youtube.js     # YouTube embed
│   ├── plugins.instagram.js   # Instagram feed
│   ├── plugins.twitter.js     # Twitter integration
│   ├── plugins.lightbox.js    # Image lightbox
│   ├── plugins.lazyload.js    # Lazy loading
│   ├── plugins.parallax.js    # Parallax scrolling
│   └── ... (42 more plugin files)
│
├── one-page/                   # One-page module
│   ├── onepage.css            # Module styles
│   └── css/                   # Module CSS
│       ├── et-line.css        # Icon set
│       ├── fonts.css          # Fonts
│       └── et-line/           # Icon font files
│
├── images/                     # Image assets
│   └── favicon.ico            # Site icon
│
└── docs/                       # Documentation (this directory)
    ├── INDEX.md               # Documentation index
    ├── PROJECT_OVERVIEW.md    # This file
    ├── TECHNICAL_ARCHITECTURE.md
    ├── API_REFERENCE.md
    ├── BUGS_AND_FIXES.md
    └── GERMAN_ARTICLE.md
```

---

## Key Features

### 1. One-Page Navigation
- Smooth scrolling between sections
- Active menu item highlighting
- Mobile-responsive hamburger menu
- Keyboard accessible

### 2. Hero Section
- Full-screen parallax video background
- Animated text rotator displaying: "awareness | mobilization | action | change | repeat"
- Call-to-action button
- Scroll indicator animation

### 3. Mentimeter Integration
- Interactive polling for audience engagement
- Sandboxed iframe for security
- Responsive container

### 4. PowerPoint Presentation
- OneDrive-hosted PowerPoint viewer
- Modal popup for full-screen viewing
- Direct presentation link

### 5. Climate Clock Widget
- Sticky footer banner
- Real-time climate urgency data
- Dismissible interface
- Auto-reveals after page load

### 6. Responsive Design
- Mobile-first approach
- Breakpoints: XS (< 576px), SM (≥ 576px), MD (≥ 768px), LG (≥ 992px), XL (≥ 1200px)
- Touch-friendly interactions
- Optimized for tablets and phones

---

## Browser Support

### Supported Browsers
- Chrome/Chromium (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)
- Opera (latest)

### Not Supported
- Internet Explorer (intentionally dropped)
- Very old mobile browsers

---

## Performance Metrics

### Current Performance
- **Total Size:** 39MB (uncompressed)
- **CSS Files:** 65+ files, ~800 KB
- **JavaScript Files:** 62 files, ~13,221 lines
- **HTTP Requests:** 100+ (unoptimized)

### Performance Issues
- No asset bundling or minification
- No gzip compression
- Heavy framework bloat (unused components)
- Synchronous script loading
- No lazy loading for non-critical assets

### Optimization Opportunities
- Bundle CSS to single file (~300 KB)
- Minify JavaScript (~70% reduction)
- Enable gzip compression (~80% reduction)
- Implement code splitting
- Remove unused CSS/JS components
- Use image optimization (WebP format)

---

## Team Credits

### Contributors
- Gabriele R.
- Cecilia L.
- Bianca L.
- Camilla M.
- Cristian G.
- Francesco C.
- Emma M.
- Filippo P.

---

## License

This project is licensed under the **Apache License 2.0**.

See the LICENSE file for full license text.

---

## Deployment

### Hosting
- **Platform:** GitHub Pages
- **URL:** https://doublec98.github.io/Environment-Group-Project/
- **Build:** Automatic deployment on push to main branch

### Deployment Process
1. Push changes to GitHub repository
2. GitHub Pages automatically builds and deploys
3. Site available within minutes at the GitHub Pages URL

### Requirements
- GitHub repository with Pages enabled
- Static HTML/CSS/JS files
- No server-side processing (except Jekyll)

---

## Getting Started

### Local Development

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Doublec98/Environment-Group-Project.git
   cd Environment-Group-Project
   ```

2. **Open in browser:**
   ```bash
   # Using Python's built-in server
   python3 -m http.server 8000

   # Or using Node.js http-server
   npx http-server -p 8000
   ```

3. **Navigate to:**
   ```
   http://localhost:8000
   ```

### Making Changes

1. **Edit HTML:** Modify `index.html`
2. **Edit Styles:** Modify `style.scss` then compile to CSS
3. **Edit JavaScript:** Modify files in `js/` directory
4. **Test locally** before pushing to GitHub

### SCSS Compilation

If editing SCSS files:

```bash
# Install SASS
npm install -g sass

# Compile SCSS to CSS
sass style.scss style.css

# Watch for changes
sass --watch style.scss:style.css
```

---

## External Dependencies

### Mentimeter
- **Purpose:** Interactive polling
- **Type:** Embedded iframe
- **URL:** https://www.menti.com/al4z4i6q8fbc

### OneDrive Presentation
- **Purpose:** PowerPoint viewer
- **Type:** Embedded iframe
- **Access:** Requires authkey

### Climate Clock
- **Purpose:** Climate urgency metrics
- **Type:** Widget script
- **URL:** https://climateclock.world

### Google Maps
- **Status:** Not configured
- **API Key:** Placeholder (needs replacement)

---

## Future Enhancements

### Recommended Improvements
1. Optimize asset loading and bundle size
2. Upgrade jQuery to version 3.x
3. Implement proper build process (Webpack/Parcel)
4. Add CSS/JS minification
5. Remove unused theme components
6. Add automated testing
7. Implement CI/CD pipeline
8. Add analytics tracking
9. Improve SEO with meta tags
10. Add Content Security Policy headers

### Feature Ideas
1. Multi-language support (Italian, English, etc.)
2. Additional interactive elements
3. Student contribution section
4. Resources and links page
5. Contact form for feedback
6. Social media integration
7. Dark mode toggle
8. Print-friendly version
9. Accessibility enhancements (WCAG 2.1 AA)
10. Offline support with Service Workers

---

## Support and Contact

For issues, questions, or contributions:

- **GitHub Issues:** https://github.com/Doublec98/Environment-Group-Project/issues
- **Repository:** https://github.com/Doublec98/Environment-Group-Project
- **School:** Liceo Sesto Properzio
- **Class:** 5CL - Team 3

---

## Changelog

### Recent Updates
- Updated index.html (commit 9183019)
- Deleted info.md (commit 2fae378)
- Updated README.md (commit 7bb59db)
- Multiple HTML refinements

For complete history, see: https://github.com/Doublec98/Environment-Group-Project/commits

---

*Documentation generated on 2025-11-17*
