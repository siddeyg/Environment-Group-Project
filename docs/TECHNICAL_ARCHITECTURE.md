# Technical Architecture Documentation

## Architecture Overview

This document provides a deep dive into the technical architecture of the Environment Group Project, explaining the design patterns, component interactions, and code structure.

---

## Table of Contents

1. [Architecture Patterns](#architecture-patterns)
2. [JavaScript Framework](#javascript-framework)
3. [CSS Architecture](#css-architecture)
4. [Component Structure](#component-structure)
5. [Data Flow](#data-flow)
6. [Module Specifications](#module-specifications)
7. [Event System](#event-system)
8. [Responsive System](#responsive-system)

---

## Architecture Patterns

### 1. Module Pattern (Namespace Pattern)

The project uses the **Module Pattern** with a global namespace `SEMICOLON` to avoid global scope pollution.

```javascript
// Global namespace
var SEMICOLON = SEMICOLON || {};

// Module definitions
SEMICOLON.initialize = {
    init: function() { /* ... */ },
    defaults: function() { /* ... */ },
    // ... more methods
};

SEMICOLON.header = {
    initialize: function() { /* ... */ },
    menufunctions: function() { /* ... */ },
    // ... more methods
};
```

**Benefits:**
- Avoids naming conflicts
- Organizes code logically
- Encapsulates functionality
- Easy to extend

**Drawbacks:**
- Not modern ES6 modules
- Still pollutes global scope with one variable
- No true private variables

---

### 2. jQuery Plugin Pattern

Custom functionality is extended via jQuery plugins:

```javascript
// Custom jQuery method
$.fn.scrollEnd = function(callback, timeout) {
    $(this).scroll(function() {
        var $this = $(this);
        if ($this.data('scrollTimeout')) {
            clearTimeout($this.data('scrollTimeout'));
        }
        $this.data('scrollTimeout', setTimeout(callback, timeout));
    });
};
```

**Usage:**
```javascript
$(window).scrollEnd(function() {
    console.log('Scroll ended');
}, 250);
```

---

### 3. Data-Attribute Driven Configuration

The framework uses HTML5 data attributes for configuration:

```html
<!-- Smooth scroll configuration -->
<a href="#section"
   data-scrollto="#section"
   data-easing="easeInOutExpo"
   data-speed="1250"
   data-offset="70">
   Link Text
</a>

<!-- Responsive classes -->
<div data-class-xs="col-12"
     data-class-md="col-6"
     data-class-lg="col-4">
   Content
</div>
```

**Benefits:**
- Declarative configuration
- No JavaScript required for basic setup
- Easy to understand and modify
- Separation of concerns

---

### 4. Observer Pattern

The framework implements observers for scroll and viewport changes:

```javascript
// Intersection Observer for element visibility
var observer = new IntersectionObserver(function(entries) {
    entries.forEach(function(entry) {
        if (entry.isIntersecting) {
            entry.target.classList.add('animated');
        }
    });
}, { threshold: 0.1 });

// Observe elements
document.querySelectorAll('.animate-on-scroll').forEach(function(el) {
    observer.observe(el);
});
```

---

## JavaScript Framework

### Core Initialization System

The framework initializes through `SEMICOLON.initialize`:

```javascript
SEMICOLON.initialize = {

    // Main entry point
    init: function() {
        SEMICOLON.initialize.defaults();
        SEMICOLON.initialize.pageTransition();
        SEMICOLON.initialize.goToTop();
        SEMICOLON.initialize.lazyLoad();
        SEMICOLON.initialize.lightbox();
        SEMICOLON.initialize.resizeVideos();
        SEMICOLON.initialize.dataResponsiveClasses();
        SEMICOLON.initialize.dataResponsiveHeights();
        SEMICOLON.initialize.stickFooterOnSmall();
    },

    // Set default configuration
    defaults: function() {
        $body = $('body');
        $wrapper = $('#wrapper');
        $header = $('#header');
        $content = $('#content');
        $footer = $('#footer');
        // ... more defaults
    },

    // Page transition effects
    pageTransition: function() {
        if ($body.hasClass('page-transition')) {
            $wrapper.animsition({
                inClass: 'fade-in',
                outClass: 'fade-out',
                inDuration: 1500,
                outDuration: 800,
                loading: true,
                loadingClass: 'css3-spinner',
                timeout: false
            });
        }
    },

    // Scroll to top button
    goToTop: function() {
        var $goToTopEl = $('#gotoTop');
        $goToTopEl.click(function() {
            $('body,html').stop(true).animate({
                scrollTop: 0
            }, 900, 'easeInOutExpo');
            return false;
        });
    },

    // Lazy load images
    lazyLoad: function() {
        if ($().lazyload) {
            $('img.lazy:not(.lazy-loaded)').lazyload({
                effect: 'fadeIn',
                failure_limit: Math.max($('img.lazy').length - 1, 0)
            });
        }
    },

    // ... more initialization methods

};
```

### Execution Flow

1. **DOM Ready:**
   ```javascript
   $(document).ready(function() {
       SEMICOLON.initialize.init();
   });
   ```

2. **Window Load:**
   ```javascript
   $(window).on('load', function() {
       SEMICOLON.initialize.lightbox();
       SEMICOLON.slider.sliderParallax();
   });
   ```

3. **Window Resize:**
   ```javascript
   $(window).on('resize', function() {
       SEMICOLON.initialize.dataResponsiveHeights();
       SEMICOLON.header.logo();
   });
   ```

4. **Window Scroll:**
   ```javascript
   $(window).on('scroll', function() {
       SEMICOLON.header.stickyMenu();
       SEMICOLON.slider.sliderParallax();
   });
   ```

---

## Header Management System

The header module handles navigation and menu behaviors:

```javascript
SEMICOLON.header = {

    // Initialize header
    initialize: function() {
        SEMICOLON.header.menufunctions();
        SEMICOLON.header.fullWidthMenu();
        SEMICOLON.header.stickyMenu();
        SEMICOLON.header.sidePanel();
        SEMICOLON.header.onePageScroll();
    },

    // Menu functionality
    menufunctions: function() {
        // Submenu toggles
        $('#primary-menu ul li:has(ul)').addClass('sub-menu');

        // Mobile menu toggle
        $('.mobile-menu-toggle').click(function() {
            $('body').toggleClass('mobile-menu-open');
        });
    },

    // Sticky header on scroll
    stickyMenu: function(headerOffset) {
        var sticky = false;
        var $headerWrap = $('#header-wrap');

        if ($body.hasClass('sticky-header')) {
            var stickyOffset = headerOffset || SEMICOLON.initialize.topScrollOffset();

            if ($(window).scrollTop() > stickyOffset) {
                if (!sticky) {
                    $headerWrap.addClass('sticky-header-shrink');
                    sticky = true;
                }
            } else {
                if (sticky) {
                    $headerWrap.removeClass('sticky-header-shrink');
                    sticky = false;
                }
            }
        }
    },

    // One-page smooth scrolling
    onePageScroll: function() {
        if ($onePageMenuEl.length > 0) {
            var onePageSpeed = $onePageMenuEl.attr('data-speed'),
                onePageOffset = $onePageMenuEl.attr('data-offset'),
                onePageEasing = $onePageMenuEl.attr('data-easing');

            if (!onePageSpeed) onePageSpeed = 1000;
            if (!onePageEasing) onePageEasing = 'easeInOutExpo';

            $onePageMenuEl.find('a[data-href]').click(function() {
                var element = $(this).attr('data-href'),
                    targetOffset = $(element).offset().top - onePageOffset;

                $('html,body').stop(true).animate({
                    scrollTop: targetOffset
                }, Number(onePageSpeed), onePageEasing);

                // Close mobile menu
                if ($body.hasClass('mobile-menu-open')) {
                    $body.removeClass('mobile-menu-open');
                }

                return false;
            });
        }
    },

    // Side panel toggle
    sidePanel: function() {
        $('.side-panel-trigger').click(function() {
            $body.toggleClass('side-panel-open');
            return false;
        });

        $('#side-panel-overlay').click(function() {
            $body.removeClass('side-panel-open');
        });
    }

};
```

---

## Slider System

The slider module manages the hero section and parallax effects:

```javascript
SEMICOLON.slider = {

    // Parallax effect on scroll
    sliderParallax: function() {
        if ($sliderParallaxEl.length > 0) {
            var parallaxSpeed = $sliderParallaxEl.attr('data-speed'),
                parallaxOffset = $(window).scrollTop();

            if (!parallaxSpeed) parallaxSpeed = 0.3;

            $sliderParallaxEl.each(function() {
                var $this = $(this),
                    elementOffset = $this.offset().top,
                    scrollPos = elementOffset - parallaxOffset;

                $this.css({
                    transform: 'translateY(' + (scrollPos * parallaxSpeed) + 'px)'
                });
            });
        }
    },

    // Fade slider elements based on scroll
    sliderElementsFade: function() {
        if ($sliderElement.length > 0) {
            var scrollPos = $(window).scrollTop(),
                windowHeight = $(window).height();

            $sliderElement.each(function() {
                var $this = $(this),
                    elementOffset = $this.offset().top,
                    fadeSpeed = $this.attr('data-fade-speed') || 1;

                if (scrollPos > elementOffset) {
                    var opacity = 1 - ((scrollPos - elementOffset) / windowHeight) * fadeSpeed;
                    if (opacity >= 0) {
                        $this.css({ opacity: opacity });
                    }
                }
            });
        }
    }

};
```

---

## CSS Architecture

### SCSS Structure

The project uses a modular SCSS architecture:

```scss
// style.scss - Main stylesheet

// 1. Variables
@import 'sass/variables/colors';
@import 'sass/variables/fonts';
@import 'sass/variables/spacing';
@import 'sass/variables/breakpoints';

// 2. Mixins
@import 'sass/mixins/responsive';
@import 'sass/mixins/utilities';

// 3. Bootstrap Framework
@import 'sass/bootstrap/grid';
@import 'sass/bootstrap/utilities';

// 4. Base Styles
@import 'sass/base/reset';
@import 'sass/base/typography';
@import 'sass/base/links';

// 5. Layout
@import 'sass/layouts/header';
@import 'sass/layouts/content';
@import 'sass/layouts/footer';

// 6. Components
@import 'sass/components/buttons';
@import 'sass/components/forms';
@import 'sass/components/modals';
@import 'sass/components/sliders';

// 7. Page-specific
@import 'sass/pages/onepage';

// 8. Utilities
@import 'sass/utilities/animations';
@import 'sass/utilities/helpers';

// 9. Dark Theme
@import 'sass/dark/variables';
@import 'sass/dark/overrides';
```

### CSS Class Naming Convention

The project uses **BEM-like** naming with Canvas theme conventions:

```css
/* Block */
.section { }

/* Element */
.section__title { }
.section__content { }

/* Modifier */
.section--dark { }
.section--full-width { }

/* Canvas specific */
.topmargin { margin-top: 30px !important; }
.bottommargin { margin-bottom: 30px !important; }
.nobottommargin { margin-bottom: 0 !important; }

.dark { /* Dark theme styles */ }
.device-sm { /* Visible only on small devices */ }
```

---

## Responsive System

### Breakpoint Detection

The framework uses **jRespond.js** for JavaScript breakpoint detection:

```javascript
// Define breakpoints
var jRes = jRespond([
    {
        label: 'smallest',
        enter: 0,
        exit: 575
    },
    {
        label: 'handheld',
        enter: 576,
        exit: 767
    },
    {
        label: 'tablet',
        enter: 768,
        exit: 991
    },
    {
        label: 'laptop',
        enter: 992,
        exit: 1199
    },
    {
        label: 'desktop',
        enter: 1200,
        exit: 10000
    }
]);

// Register breakpoint events
jRes.addFunc({
    breakpoint: 'handheld',
    enter: function() {
        // Mobile-specific code
        SEMICOLON.header.responsiveMenuClass();
    },
    exit: function() {
        // Desktop-specific code
        SEMICOLON.header.fullWidthMenu();
    }
});
```

### CSS Media Queries

```scss
// Breakpoint variables
$screen-xs: 0;
$screen-sm: 576px;
$screen-md: 768px;
$screen-lg: 992px;
$screen-xl: 1200px;

// Usage
.element {
    width: 100%;

    @media (min-width: $screen-md) {
        width: 50%;
    }

    @media (min-width: $screen-lg) {
        width: 33.333%;
    }
}

// Device-specific classes
@media (max-width: $screen-sm - 1) {
    .not-dark .device-sm-d-none { display: none !important; }
}
```

### Data-Driven Responsive Classes

Elements can change classes based on breakpoints:

```html
<div class="col-12"
     data-class-md="col-6"
     data-class-lg="col-4">
    Content
</div>
```

JavaScript handler:

```javascript
SEMICOLON.initialize.dataResponsiveClasses = function() {
    var $dataClassXs = $('[data-class-xs]'),
        $dataClassSm = $('[data-class-sm]'),
        $dataClassMd = $('[data-class-md]'),
        $dataClassLg = $('[data-class-lg]'),
        $dataClassXl = $('[data-class-xl]');

    if ($dataClassXs.length > 0) {
        $dataClassXs.each(function() {
            var element = $(this),
                dataClass = element.attr('data-class-xs'),
                dataClassXs = element.attr('data-class-xs-' + currentBreakpoint);

            if (currentBreakpoint === 'xs') {
                element.addClass(dataClass);
            } else {
                element.removeClass(dataClass);
            }
        });
    }
    // ... similar for other breakpoints
};
```

---

## Component Structure

### One-Page Navigation Component

**HTML Structure:**
```html
<nav id="primary-menu" class="style-3 one-page-menu"
     data-speed="1250"
     data-easing="easeInOutExpo"
     data-offset="65">
    <ul class="menu-container">
        <li class="menu-item">
            <a href="#" data-href="#top">
                <div>Home</div>
            </a>
        </li>
        <li class="menu-item">
            <a href="#" data-href="#section-about">
                <div>Mentimeter</div>
            </a>
        </li>
        <li class="menu-item">
            <a href="#" data-href="#section-works">
                <div>Powerpoint</div>
            </a>
        </li>
    </ul>
</nav>
```

**JavaScript Handler:**
```javascript
// Located in: js/plugins.onepage.js

(function($) {
    'use strict';

    var onePageMenu = {

        init: function() {
            this.bindEvents();
        },

        bindEvents: function() {
            var $menu = $('.one-page-menu');

            if ($menu.length > 0) {
                this.smoothScroll($menu);
                this.activeMenuItem($menu);
            }
        },

        smoothScroll: function($menu) {
            var speed = $menu.data('speed') || 1000,
                easing = $menu.data('easing') || 'easeInOutExpo',
                offset = $menu.data('offset') || 0;

            $menu.find('a[data-href]').on('click', function(e) {
                e.preventDefault();

                var $this = $(this),
                    target = $this.data('href'),
                    $target = $(target);

                if ($target.length) {
                    var targetOffset = $target.offset().top - offset;

                    $('html, body').animate({
                        scrollTop: targetOffset
                    }, speed, easing);
                }
            });
        },

        activeMenuItem: function($menu) {
            var $menuItems = $menu.find('a[data-href]'),
                $sections = $menuItems.map(function() {
                    var href = $(this).data('href');
                    return $(href);
                });

            $(window).on('scroll', function() {
                var scrollPos = $(window).scrollTop() + 100;

                $sections.each(function(index) {
                    var $section = $(this),
                        sectionTop = $section.offset().top,
                        sectionBottom = sectionTop + $section.outerHeight();

                    if (scrollPos >= sectionTop && scrollPos < sectionBottom) {
                        $menuItems.removeClass('current');
                        $menuItems.eq(index).addClass('current');
                    }
                });
            });
        }

    };

    // Initialize on DOM ready
    $(document).ready(function() {
        onePageMenu.init();
    });

})(jQuery);
```

### Modal Component

**HTML Structure:**
```html
<div class="modal fade" id="presentationModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">
                    <span>&times;</span>
                </button>
                <h4 class="modal-title">Presentation</h4>
            </div>
            <div class="modal-body">
                <iframe src="..."></iframe>
            </div>
        </div>
    </div>
</div>
```

**Bootstrap Modal Integration:**
```javascript
// Initialize modal
$('#presentationModal').modal({
    show: false,
    backdrop: true,
    keyboard: true
});

// Open modal
$('.open-modal').click(function() {
    $('#presentationModal').modal('show');
});

// Close modal
$('.close-modal').click(function() {
    $('#presentationModal').modal('hide');
});
```

---

## Data Flow Diagram

```
User Interaction (click, scroll, resize)
    ↓
Event Listener (jQuery event binding)
    ↓
SEMICOLON Module Method
    ↓
DOM Query (jQuery selector)
    ↓
Calculation/Logic (offset, easing, etc.)
    ↓
DOM Manipulation (addClass, css, animate)
    ↓
Visual Update (browser repaint)
```

### Example: Smooth Scroll Flow

1. **User clicks menu link** with `data-href="#section"`
2. **Click event captured** by one-page module
3. **Target element queried:** `$(target)`
4. **Offset calculated:** `targetOffset = $target.offset().top - offset`
5. **Animation triggered:** `$('html,body').animate({ scrollTop: targetOffset })`
6. **Page scrolls smoothly** to target section
7. **Active menu item updated** via scroll event listener

---

## Event System

### Event Registration

```javascript
// Document ready
$(document).ready(function() {
    SEMICOLON.initialize.init();
});

// Window load
$(window).on('load', function() {
    SEMICOLON.initialize.lightbox();
});

// Window resize (debounced)
var resizeTimer;
$(window).on('resize', function() {
    clearTimeout(resizeTimer);
    resizeTimer = setTimeout(function() {
        SEMICOLON.initialize.dataResponsiveHeights();
    }, 250);
});

// Window scroll (throttled)
var scrollTimer;
$(window).on('scroll', function() {
    if (!scrollTimer) {
        scrollTimer = setTimeout(function() {
            SEMICOLON.header.stickyMenu();
            scrollTimer = null;
        }, 100);
    }
});
```

### Custom Events

```javascript
// Trigger custom event
$body.trigger('onepageScroll', [target, speed]);

// Listen for custom event
$body.on('onepageScroll', function(e, target, speed) {
    console.log('Scrolling to', target, 'at speed', speed);
});
```

---

## Performance Considerations

### Current Issues

1. **No event throttling/debouncing** - Scroll and resize events fire too frequently
2. **Multiple DOM queries** - Same elements queried repeatedly
3. **Synchronous script loading** - Blocks page rendering
4. **No lazy initialization** - All plugins load immediately
5. **Heavy jQuery usage** - Modern browsers have better native APIs

### Recommended Improvements

```javascript
// Debounce utility
function debounce(func, wait) {
    var timeout;
    return function() {
        var context = this, args = arguments;
        clearTimeout(timeout);
        timeout = setTimeout(function() {
            func.apply(context, args);
        }, wait);
    };
}

// Throttle utility
function throttle(func, limit) {
    var inThrottle;
    return function() {
        var context = this, args = arguments;
        if (!inThrottle) {
            func.apply(context, args);
            inThrottle = true;
            setTimeout(function() {
                inThrottle = false;
            }, limit);
        }
    };
}

// Usage
$(window).on('resize', debounce(function() {
    SEMICOLON.initialize.dataResponsiveHeights();
}, 250));

$(window).on('scroll', throttle(function() {
    SEMICOLON.header.stickyMenu();
}, 100));
```

---

## Security Architecture

### Content Security

1. **iframe Sandboxing:**
   ```html
   <iframe sandbox="allow-scripts allow-same-origin" src="..."></iframe>
   ```

2. **XSS Prevention:**
   - All user input should be sanitized (currently no forms accept user input)
   - jQuery text() method used instead of html() where possible

3. **HTTPS Enforcement:**
   - All external resources should use HTTPS
   - Mixed content warnings avoided

### API Security

1. **API Key Management:**
   - Google Maps API key should be restricted by domain
   - OneDrive authkey should be regenerated regularly
   - Sensitive keys should be environment variables (not applicable for static site)

---

## Extension Points

### Adding New Sections

```html
<!-- Add new section to HTML -->
<section id="new-section" class="section">
    <div class="container">
        <h2>New Section</h2>
        <p>Content here</p>
    </div>
</section>

<!-- Add menu item -->
<li class="menu-item">
    <a href="#" data-href="#new-section">
        <div>New Section</div>
    </a>
</li>
```

### Creating Custom Plugins

```javascript
// Define plugin
$.fn.myPlugin = function(options) {
    var settings = $.extend({
        speed: 300,
        easing: 'linear'
    }, options);

    return this.each(function() {
        var $this = $(this);

        // Plugin logic
        $this.on('click', function() {
            $this.animate({ opacity: 0 }, settings.speed, settings.easing);
        });
    });
};

// Usage
$('.my-element').myPlugin({
    speed: 500,
    easing: 'easeInOutExpo'
});
```

### Extending SEMICOLON Namespace

```javascript
// Add new module
SEMICOLON.customModule = {

    initialize: function() {
        this.bindEvents();
    },

    bindEvents: function() {
        // Event bindings
    },

    customMethod: function() {
        // Custom functionality
    }

};

// Initialize module
$(document).ready(function() {
    SEMICOLON.customModule.initialize();
});
```

---

## Testing Architecture

### Current State
- **No automated tests** present
- Manual testing required
- No CI/CD pipeline

### Recommended Testing Strategy

```javascript
// Unit tests (with Jest)
describe('SEMICOLON.initialize', () => {
    test('should initialize without errors', () => {
        expect(() => SEMICOLON.initialize.init()).not.toThrow();
    });
});

// Integration tests
describe('One-page navigation', () => {
    test('should scroll to section on click', () => {
        const link = document.querySelector('[data-href="#section"]');
        link.click();

        setTimeout(() => {
            expect(window.scrollY).toBeGreaterThan(0);
        }, 1000);
    });
});

// E2E tests (with Cypress)
describe('Environment Group Project', () => {
    it('should load homepage', () => {
        cy.visit('/');
        cy.contains('awareness');
    });

    it('should navigate to Mentimeter section', () => {
        cy.visit('/');
        cy.contains('Mentimeter').click();
        cy.url().should('include', '#section-about');
    });
});
```

---

*Technical documentation for Environment Group Project*
*Generated: 2025-11-17*
