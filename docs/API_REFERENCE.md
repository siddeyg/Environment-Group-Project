# API Reference Documentation

## SEMICOLON Framework API

This document provides a comprehensive API reference for the SEMICOLON JavaScript framework used in the Environment Group Project.

---

## Table of Contents

1. [SEMICOLON.initialize](#semicoloninitialize)
2. [SEMICOLON.header](#semicolonheader)
3. [SEMICOLON.slider](#semicolonslider)
4. [SEMICOLON.isMobile](#semicolonismobile)
5. [jQuery Extensions](#jquery-extensions)
6. [Data Attributes](#data-attributes)
7. [CSS Classes](#css-classes)
8. [Events](#events)

---

## SEMICOLON.initialize

Core initialization module for the framework.

### Methods

#### `init()`

Main initialization method. Calls all initialization functions in sequence.

**Usage:**
```javascript
SEMICOLON.initialize.init();
```

**Called automatically on:**
- `$(document).ready()`

---

#### `defaults()`

Sets default jQuery object references for commonly used elements.

**Sets:**
- `$body` - `<body>` element
- `$wrapper` - `#wrapper` element
- `$header` - `#header` element
- `$content` - `#content` element
- `$footer` - `#footer` element

**Usage:**
```javascript
SEMICOLON.initialize.defaults();
```

---

#### `pageTransition()`

Initializes page transition effects.

**Requirements:**
- Body must have class `page-transition`
- Animsition plugin must be loaded

**Options:**
- `inClass`: Animation class for page enter (default: 'fade-in')
- `outClass`: Animation class for page exit (default: 'fade-out')
- `inDuration`: Enter animation duration in ms (default: 1500)
- `outDuration`: Exit animation duration in ms (default: 800)

**Usage:**
```javascript
SEMICOLON.initialize.pageTransition();
```

---

#### `goToTop()`

Initializes scroll-to-top button functionality.

**Requirements:**
- Element with ID `#gotoTop` must exist

**Behavior:**
- Animates scroll to top of page
- Duration: 900ms
- Easing: `easeInOutExpo`

**Usage:**
```javascript
SEMICOLON.initialize.goToTop();
```

---

#### `lazyLoad()`

Initializes lazy loading for images.

**Requirements:**
- jQuery LazyLoad plugin must be loaded
- Images must have class `lazy`

**Options:**
- `effect`: Fade-in effect on image load
- `failure_limit`: Number of images to check before stopping

**HTML:**
```html
<img class="lazy" data-src="image.jpg" alt="Description">
```

**Usage:**
```javascript
SEMICOLON.initialize.lazyLoad();
```

---

#### `lightbox()`

Initializes lightbox/popup functionality for images and videos.

**Requirements:**
- Magnific Popup plugin must be loaded
- Elements must have appropriate classes

**Supported Types:**
- Images: `.image-popup`
- Videos: `.video-popup`
- Iframes: `.iframe-popup`
- Galleries: `.gallery-popup`

**HTML:**
```html
<a href="large-image.jpg" class="image-popup">
    <img src="thumbnail.jpg" alt="Image">
</a>
```

**Usage:**
```javascript
SEMICOLON.initialize.lightbox();
```

---

#### `resizeVideos()`

Makes embedded videos responsive.

**Requirements:**
- Videos must be wrapped in `.video-wrap` element

**Supported:**
- YouTube embeds
- Vimeo embeds
- HTML5 `<video>` elements

**HTML:**
```html
<div class="video-wrap">
    <iframe src="https://www.youtube.com/embed/VIDEO_ID"></iframe>
</div>
```

**Usage:**
```javascript
SEMICOLON.initialize.resizeVideos();
```

---

#### `dataResponsiveClasses()`

Applies responsive classes based on viewport size using data attributes.

**Data Attributes:**
- `data-class-xs`: Class for extra small devices (< 576px)
- `data-class-sm`: Class for small devices (≥ 576px)
- `data-class-md`: Class for medium devices (≥ 768px)
- `data-class-lg`: Class for large devices (≥ 992px)
- `data-class-xl`: Class for extra large devices (≥ 1200px)

**HTML:**
```html
<div class="col-12"
     data-class-md="col-6"
     data-class-lg="col-4">
    Content
</div>
```

**Usage:**
```javascript
SEMICOLON.initialize.dataResponsiveClasses();
```

---

#### `dataResponsiveHeights()`

Sets element heights dynamically based on data attributes.

**Data Attributes:**
- `data-height-xs`: Height for extra small devices
- `data-height-sm`: Height for small devices
- `data-height-md`: Height for medium devices
- `data-height-lg`: Height for large devices
- `data-height-xl`: Height for extra large devices

**HTML:**
```html
<div data-height-xs="300"
     data-height-md="400"
     data-height-lg="500">
    Content
</div>
```

**Usage:**
```javascript
SEMICOLON.initialize.dataResponsiveHeights();
```

---

#### `stickFooterOnSmall()`

Makes footer sticky on small screens when content is shorter than viewport.

**Behavior:**
- Checks if content height < viewport height
- Adds padding to wrapper to push footer down
- Only applies on small screens

**Usage:**
```javascript
SEMICOLON.initialize.stickFooterOnSmall();
```

---

#### `topScrollOffset()`

Calculates the offset for scroll position based on header height.

**Returns:**
- `Number` - Offset value in pixels

**Usage:**
```javascript
var offset = SEMICOLON.initialize.topScrollOffset();
```

---

## SEMICOLON.header

Header and navigation management module.

### Methods

#### `initialize()`

Initializes all header functionality.

**Usage:**
```javascript
SEMICOLON.header.initialize();
```

---

#### `menufunctions()`

Sets up menu behaviors including submenu toggles and mobile menu.

**Behavior:**
- Adds `sub-menu` class to menu items with children
- Handles submenu toggle on mobile
- Mobile menu open/close functionality

**Usage:**
```javascript
SEMICOLON.header.menufunctions();
```

---

#### `fullWidthMenu()`

Adjusts menu to full width on larger screens.

**Requirements:**
- Menu must have class `full-width-menu`

**Usage:**
```javascript
SEMICOLON.header.fullWidthMenu();
```

---

#### `stickyMenu(headerOffset)`

Makes header sticky on scroll.

**Parameters:**
- `headerOffset` (Number, optional): Custom offset for sticky behavior

**Requirements:**
- Body must have class `sticky-header`
- Header wrap must have ID `#header-wrap`

**Behavior:**
- Adds `sticky-header-shrink` class when scrolled past offset
- Removes class when scrolled back to top

**Usage:**
```javascript
SEMICOLON.header.stickyMenu();
// or with custom offset
SEMICOLON.header.stickyMenu(100);
```

---

#### `onePageScroll()`

Enables smooth scrolling navigation for one-page layouts.

**Requirements:**
- Menu must have class `one-page-menu`
- Menu items must have `data-href` attributes

**Data Attributes:**
- `data-speed`: Animation duration in ms (default: 1000)
- `data-offset`: Scroll offset in pixels (default: 0)
- `data-easing`: jQuery easing function (default: 'easeInOutExpo')

**HTML:**
```html
<nav class="one-page-menu"
     data-speed="1250"
     data-offset="65"
     data-easing="easeInOutExpo">
    <ul>
        <li><a href="#" data-href="#section1">Section 1</a></li>
        <li><a href="#" data-href="#section2">Section 2</a></li>
    </ul>
</nav>
```

**Usage:**
```javascript
SEMICOLON.header.onePageScroll();
```

---

#### `sidePanel()`

Manages side panel toggle functionality.

**Requirements:**
- Trigger element with class `.side-panel-trigger`
- Overlay element with ID `#side-panel-overlay`

**Behavior:**
- Toggles `side-panel-open` class on body
- Closes panel on overlay click

**HTML:**
```html
<a href="#" class="side-panel-trigger">Open Panel</a>

<div id="side-panel">
    <!-- Panel content -->
</div>

<div id="side-panel-overlay"></div>
```

**Usage:**
```javascript
SEMICOLON.header.sidePanel();
```

---

#### `logo()`

Handles logo display and sizing based on header state.

**Behavior:**
- Shows/hides logo based on header style
- Adjusts logo size on scroll (for sticky header)

**Usage:**
```javascript
SEMICOLON.header.logo();
```

---

## SEMICOLON.slider

Slider and parallax effect management.

### Methods

#### `sliderParallax()`

Applies parallax effect to slider elements on scroll.

**Requirements:**
- Elements must have class `.slider-parallax`

**Data Attributes:**
- `data-speed`: Parallax speed multiplier (default: 0.3)

**HTML:**
```html
<div class="slider-parallax" data-speed="0.5">
    <!-- Content -->
</div>
```

**Behavior:**
- Translates element position based on scroll
- Creates depth effect

**Usage:**
```javascript
SEMICOLON.slider.sliderParallax();
```

**Called automatically on:**
- `$(window).scroll()`
- `$(window).resize()`

---

#### `sliderElementsFade()`

Fades out slider elements based on scroll position.

**Requirements:**
- Elements must have class `.slider-element-fade`

**Data Attributes:**
- `data-fade-speed`: Fade speed multiplier (default: 1)

**HTML:**
```html
<div class="slider-element-fade" data-fade-speed="1.5">
    <!-- Content -->
</div>
```

**Behavior:**
- Reduces opacity as user scrolls down
- Creates fade-out effect

**Usage:**
```javascript
SEMICOLON.slider.sliderElementsFade();
```

---

## SEMICOLON.isMobile

Device detection utilities.

### Properties

#### `iOS()`

Detects iOS devices.

**Returns:**
- `Boolean` - `true` if iOS device, `false` otherwise

**Usage:**
```javascript
if (SEMICOLON.isMobile.iOS()) {
    // iOS-specific code
}
```

---

#### `Android()`

Detects Android devices.

**Returns:**
- `Boolean` - `true` if Android device, `false` otherwise

**Usage:**
```javascript
if (SEMICOLON.isMobile.Android()) {
    // Android-specific code
}
```

---

#### `any()`

Detects any mobile device.

**Returns:**
- `Boolean` - `true` if mobile device, `false` otherwise

**Usage:**
```javascript
if (SEMICOLON.isMobile.any()) {
    // Mobile-specific code
}
```

---

## jQuery Extensions

Custom jQuery methods added by the framework.

### $.fn.scrollEnd(callback, timeout)

Executes callback when scrolling ends.

**Parameters:**
- `callback` (Function): Function to call when scroll ends
- `timeout` (Number): Delay in ms before considering scroll ended (default: 250)

**Usage:**
```javascript
$(window).scrollEnd(function() {
    console.log('Scrolling has ended');
}, 300);
```

---

## Data Attributes

Complete reference for data attributes used in the framework.

### Navigation & Scrolling

| Attribute | Type | Default | Description |
|-----------|------|---------|-------------|
| `data-href` | String | - | Target element ID for smooth scroll |
| `data-scrollto` | String | - | Alternative to data-href |
| `data-speed` | Number | 1000 | Animation duration in ms |
| `data-offset` | Number | 0 | Scroll offset in pixels |
| `data-easing` | String | 'easeInOutExpo' | jQuery easing function |

**Example:**
```html
<a href="#"
   data-href="#section"
   data-speed="1500"
   data-offset="70"
   data-easing="easeOutQuad">
   Link Text
</a>
```

---

### Responsive Classes

| Attribute | Type | Description |
|-----------|------|-------------|
| `data-class-xs` | String | Class for screens < 576px |
| `data-class-sm` | String | Class for screens ≥ 576px |
| `data-class-md` | String | Class for screens ≥ 768px |
| `data-class-lg` | String | Class for screens ≥ 992px |
| `data-class-xl` | String | Class for screens ≥ 1200px |

**Example:**
```html
<div data-class-xs="text-center"
     data-class-md="text-left">
    Content
</div>
```

---

### Responsive Heights

| Attribute | Type | Description |
|-----------|------|-------------|
| `data-height-xs` | Number | Height for screens < 576px |
| `data-height-sm` | Number | Height for screens ≥ 576px |
| `data-height-md` | Number | Height for screens ≥ 768px |
| `data-height-lg` | Number | Height for screens ≥ 992px |
| `data-height-xl` | Number | Height for screens ≥ 1200px |

**Example:**
```html
<div data-height-xs="200"
     data-height-md="300"
     data-height-lg="400">
    Content
</div>
```

---

### Animations & Effects

| Attribute | Type | Default | Description |
|-----------|------|---------|-------------|
| `data-animate` | String | - | Animation class to apply |
| `data-delay` | Number | 0 | Animation delay in ms |
| `data-speed` | Number | 400 | Animation duration in ms |

**Example:**
```html
<div data-animate="fadeInUp"
     data-delay="200"
     data-speed="600">
    Animated Content
</div>
```

---

### Parallax

| Attribute | Type | Default | Description |
|-----------|------|---------|-------------|
| `data-speed` | Number | 0.3 | Parallax speed multiplier |

**Example:**
```html
<div class="slider-parallax" data-speed="0.5">
    Parallax Content
</div>
```

---

### Sliders & Carousels

| Attribute | Type | Default | Description |
|-----------|------|---------|-------------|
| `data-autoplay` | Boolean | false | Auto-advance slides |
| `data-interval` | Number | 5000 | Time between slides (ms) |
| `data-loop` | Boolean | true | Loop slides |
| `data-nav` | Boolean | true | Show navigation arrows |
| `data-dots` | Boolean | true | Show dot indicators |

**Example:**
```html
<div class="carousel"
     data-autoplay="true"
     data-interval="3000"
     data-loop="true">
    <!-- Slides -->
</div>
```

---

## CSS Classes

### Layout Classes

| Class | Description |
|-------|-------------|
| `.container` | Responsive fixed-width container |
| `.container-fluid` | Full-width container |
| `.row` | Flexbox row wrapper |
| `.col-*` | Grid columns (Bootstrap) |

---

### Spacing Utilities

| Class | Description |
|-------|-------------|
| `.topmargin` | Add top margin (30px) |
| `.topmargin-sm` | Small top margin (20px) |
| `.topmargin-lg` | Large top margin (50px) |
| `.bottommargin` | Add bottom margin (30px) |
| `.bottommargin-sm` | Small bottom margin (20px) |
| `.bottommargin-lg` | Large bottom margin (50px) |
| `.nobottommargin` | Remove bottom margin |
| `.notopmargin` | Remove top margin |

---

### Display Utilities

| Class | Description |
|-------|-------------|
| `.d-none` | Hide element |
| `.d-block` | Display as block |
| `.d-inline` | Display as inline |
| `.d-inline-block` | Display as inline-block |
| `.d-flex` | Display as flex |

---

### Responsive Display

| Class | Description |
|-------|-------------|
| `.device-xs` | Show only on XS screens |
| `.device-sm` | Show only on SM screens |
| `.device-md` | Show only on MD screens |
| `.device-lg` | Show only on LG screens |
| `.device-xl` | Show only on XL screens |

---

### Text Utilities

| Class | Description |
|-------|-------------|
| `.text-left` | Align text left |
| `.text-center` | Align text center |
| `.text-right` | Align text right |
| `.text-uppercase` | Transform to uppercase |
| `.text-lowercase` | Transform to lowercase |
| `.text-capitalize` | Capitalize first letter |

---

### Theme Classes

| Class | Description |
|-------|-------------|
| `.dark` | Apply dark theme |
| `.sticky-header` | Enable sticky header |
| `.page-transition` | Enable page transitions |
| `.mobile-menu-open` | Mobile menu open state |
| `.side-panel-open` | Side panel open state |

---

### Navigation Classes

| Class | Description |
|-------|-------------|
| `.one-page-menu` | Enable one-page scrolling |
| `.menu-item` | Navigation menu item |
| `.sub-menu` | Has submenu children |
| `.current` | Active/current menu item |

---

### Animation Classes

| Class | Description |
|-------|-------------|
| `.animated` | Animated element |
| `.fadeIn` | Fade in animation |
| `.fadeOut` | Fade out animation |
| `.fadeInUp` | Fade in from bottom |
| `.fadeInDown` | Fade in from top |
| `.slideInLeft` | Slide in from left |
| `.slideInRight` | Slide in from right |
| `.zoomIn` | Zoom in animation |

---

## Events

### Custom Events

The framework triggers custom events that you can listen for:

#### `onepageScroll`

Fired when one-page scroll animation starts.

**Parameters:**
- `target`: Target element selector
- `speed`: Animation speed in ms

**Usage:**
```javascript
$('body').on('onepageScroll', function(e, target, speed) {
    console.log('Scrolling to', target, 'at speed', speed);
});
```

---

#### `stickyMenuActivate`

Fired when sticky header activates.

**Usage:**
```javascript
$('body').on('stickyMenuActivate', function() {
    console.log('Sticky header activated');
});
```

---

#### `stickyMenuDeactivate`

Fired when sticky header deactivates.

**Usage:**
```javascript
$('body').on('stickyMenuDeactivate', function() {
    console.log('Sticky header deactivated');
});
```

---

### Standard jQuery Events Used

| Event | Element | Description |
|-------|---------|-------------|
| `click` | Links, buttons | User clicks element |
| `scroll` | Window | Page scrolls |
| `resize` | Window | Window resized |
| `load` | Window | Page fully loaded |
| `ready` | Document | DOM ready |

**Usage:**
```javascript
// Listen for custom scroll end
$(window).scrollEnd(function() {
    console.log('Scroll ended');
}, 250);

// Listen for window load
$(window).on('load', function() {
    console.log('Page fully loaded');
});
```

---

## Configuration Object

Global configuration can be set before initialization:

```javascript
// Set before SEMICOLON.initialize.init()
SEMICOLON.config = {
    smoothScroll: {
        speed: 1500,
        easing: 'easeInOutExpo',
        offset: 70
    },
    stickyHeader: {
        offset: 100,
        shrinkLogo: true
    },
    lazyLoad: {
        effect: 'fadeIn',
        threshold: 200
    }
};

// Then initialize
SEMICOLON.initialize.init();
```

---

## External Plugin APIs

### Bootstrap Modal

**Show Modal:**
```javascript
$('#modalId').modal('show');
```

**Hide Modal:**
```javascript
$('#modalId').modal('hide');
```

**Modal Options:**
```javascript
$('#modalId').modal({
    backdrop: true,    // Show backdrop
    keyboard: true,    // Close on ESC
    show: false       // Don't show immediately
});
```

---

### jQuery Validation

**Initialize Form Validation:**
```javascript
$('#formId').validate({
    rules: {
        email: {
            required: true,
            email: true
        },
        name: {
            required: true,
            minlength: 2
        }
    },
    messages: {
        email: 'Please enter a valid email',
        name: 'Please enter your name'
    }
});
```

---

### Magnific Popup (Lightbox)

**Initialize Lightbox:**
```javascript
$('.image-popup').magnificPopup({
    type: 'image',
    gallery: {
        enabled: true
    }
});
```

---

## Browser Compatibility

### Supported Features

| Feature | Chrome | Firefox | Safari | Edge |
|---------|--------|---------|--------|------|
| Smooth Scroll | ✓ | ✓ | ✓ | ✓ |
| CSS Animations | ✓ | ✓ | ✓ | ✓ |
| Flexbox | ✓ | ✓ | ✓ | ✓ |
| jQuery 2.x | ✓ | ✓ | ✓ | ✓ |

### Polyfills Required

None required for modern browsers. For older browsers:
- Intersection Observer polyfill (for animation triggers)
- Smooth scroll polyfill (for smooth scrolling)

---

## Error Handling

### Common Issues

**Menu not scrolling smoothly:**
```javascript
// Check if data-href exists
if (!$(this).data('href')) {
    console.error('data-href attribute missing');
}
```

**Sticky header not working:**
```javascript
// Verify sticky-header class
if (!$('body').hasClass('sticky-header')) {
    console.warn('sticky-header class not found on body');
}
```

---

## Performance Tips

1. **Minimize DOM Queries:**
   ```javascript
   // Bad
   $('#element').addClass('class');
   $('#element').css('color', 'red');

   // Good
   var $el = $('#element');
   $el.addClass('class').css('color', 'red');
   ```

2. **Debounce Scroll/Resize Events:**
   ```javascript
   var resizeTimer;
   $(window).on('resize', function() {
       clearTimeout(resizeTimer);
       resizeTimer = setTimeout(function() {
           // Your code
       }, 250);
   });
   ```

3. **Use Event Delegation:**
   ```javascript
   // Bad
   $('.menu-item').on('click', handler);

   // Good
   $('#menu').on('click', '.menu-item', handler);
   ```

---

*API Reference for Environment Group Project*
*Framework Version: Canvas 6.5.4*
*Generated: 2025-11-17*
