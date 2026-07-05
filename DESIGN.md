---
name: Blood Moon
colors:
  surface: '#131313'
  surface-dim: '#131313'
  surface-bright: '#3a3939'
  surface-container-lowest: '#0e0e0e'
  surface-container-low: '#1c1b1b'
  surface-container: '#201f1f'
  surface-container-high: '#2a2a2a'
  surface-container-highest: '#353534'
  on-surface: '#e5e2e1'
  on-surface-variant: '#e4beb9'
  inverse-surface: '#e5e2e1'
  inverse-on-surface: '#313030'
  outline: '#ab8985'
  outline-variant: '#5b403d'
  surface-tint: '#ffb4ab'
  primary: '#ffb4ab'
  on-primary: '#690005'
  primary-container: '#b91c1c'
  on-primary-container: '#ffcdc7'
  inverse-primary: '#b91c1c'
  secondary: '#ffb2bb'
  on-secondary: '#5e1425'
  secondary-container: '#7e2d3d'
  on-secondary-container: '#ff9caa'
  tertiary: '#c8c6c5'
  on-tertiary: '#303030'
  tertiary-container: '#5f5e5e'
  on-tertiary-container: '#dad8d7'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#ffdad6'
  primary-fixed-dim: '#ffb4ab'
  on-primary-fixed: '#410002'
  on-primary-fixed-variant: '#93000b'
  secondary-fixed: '#ffd9dd'
  secondary-fixed-dim: '#ffb2bb'
  on-secondary-fixed: '#400012'
  on-secondary-fixed-variant: '#7b2b3b'
  tertiary-fixed: '#e5e2e1'
  tertiary-fixed-dim: '#c8c6c5'
  on-tertiary-fixed: '#1b1b1c'
  on-tertiary-fixed-variant: '#474746'
  background: '#131313'
  on-background: '#e5e2e1'
  surface-variant: '#353534'
typography:
  headline-lg:
    fontFamily: Space Grotesk
    fontSize: 48px
    fontWeight: '600'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Space Grotesk
    fontSize: 32px
    fontWeight: '500'
    lineHeight: '1.2'
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Space Grotesk
    fontSize: 24px
    fontWeight: '500'
    lineHeight: '1.3'
  body-lg:
    fontFamily: Space Grotesk
    fontSize: 18px
    fontWeight: '400'
    lineHeight: '1.6'
  body-md:
    fontFamily: Space Grotesk
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.6'
  label-md:
    fontFamily: Space Grotesk
    fontSize: 14px
    fontWeight: '600'
    lineHeight: '1'
    letterSpacing: 0.05em
  label-sm:
    fontFamily: Space Grotesk
    fontSize: 12px
    fontWeight: '500'
    lineHeight: '1'
    letterSpacing: 0.03em
rounded:
  sm: 0.125rem
  DEFAULT: 0.25rem
  md: 0.375rem
  lg: 0.5rem
  xl: 0.75rem
  full: 9999px
spacing:
  unit: 8px
  gutter: 24px
  margin: 48px
  container-max: 1280px
---

## Brand & Style

The design system is anchored in an aesthetic of "atmospheric technicality." It moves away from high-contrast aggression toward a more cinematic, low-light experience. The target audience includes tech-forward professionals and enthusiasts who value discretion, precision, and a premium tactile feel. 

The visual style is a hybrid of **Minimalism** and **Glassmorphism**. It utilizes expansive, dark voids (obsidian) to create a sense of depth, while technical elements are rendered with sharp precision. Soft, low-intensity gradients provide a sense of illumination without overwhelming the user, evoking the subtle glow of high-end laboratory equipment or deep-space instrumentation.

## Colors

The palette is built upon a foundation of **Obsidian (#050505)** and **Deep Charcoal (#121212)**. These layers provide the necessary "true dark" canvas that allows accent colors to feel luminous rather than harsh. 

The primary accent is a **Muted Crimson**, used sparingly for critical actions and brand markers. A **Dark Maroon** serves as a secondary support color, often used for subtle hover states or depth-defining gradients. Gradients should always be radial or 135-degree linear, transitioning from a dark maroon into pure black with a 20% opacity stop to maintain a "low-intensity" feel. Text is rendered in off-whites and cool greys to ensure legibility while maintaining the dark atmosphere.

## Typography

This design system utilizes **Space Grotesk** exclusively to reinforce its high-tech, geometric identity. The typeface’s unique terminals and futuristic structure provide enough character that additional decorative elements are rarely needed. 

Headlines should use tighter letter spacing and heavier weights to command attention against the dark backgrounds. Body text maintains a generous line height (1.6) to prevent eye strain in low-light environments. Labels are frequently used in uppercase with increased tracking to evoke a "technical readout" aesthetic, perfect for data-dense interfaces or navigational breadcrumbs.

## Layout & Spacing

The design system employs a **Fixed Grid** model within a 1280px container for desktop views to ensure a controlled, editorial-quality composition. A 12-column grid provides the structural foundation, utilizing 24px gutters to allow elements enough "breathing room" to exist as distinct objects on the dark canvas.

Spacing follows a strict 8px base-unit rhythm. For internal component padding, use smaller increments (8px, 16px), while layout-level sections should use larger leaps (48px, 64px, 80px) to create the "premium" sense of whitespace. Alignment should be rigid and mathematical to reflect the high-tech nature of the design system.

## Elevation & Depth

Depth is communicated through **Tonal Layering** and **Glassmorphism** rather than traditional drop shadows. 

1. **Base:** Obsidian (#050505).
2. **Surface:** Deep Charcoal (#121212) with a 1px low-opacity border (White at 5% opacity) to define the edge.
3. **Overlay:** Semi-transparent Dark Maroon with a backdrop-blur (12px to 20px).

When shadows are necessary, they should be "Ambient Glows"—very large, diffused shadows tinted with the Primary Crimson color at extremely low opacity (3-5%). This suggests that elevated elements are subtly "backlit" by a red moon-like glow.

## Shapes

The design system uses a **Soft (Level 1)** roundedness approach. This maintains the "technical" feel of sharp corners while providing enough of a radius (4px to 12px) to feel modern and touch-friendly. 

Interactive elements like buttons and input fields use a consistent 4px radius. Larger containers like cards or modals may use 8px or 12px to soften the overall composition. Avoid pill-shaped buttons; rectangles with soft corners better preserve the sophisticated, grid-aligned aesthetic.

## Components

- **Buttons:** Primary buttons use a subtle gradient from Crimson to Dark Maroon with white text. Secondary buttons are Ghost-style with a 1px border of Dark Maroon.
- **Input Fields:** Backgrounds are Obsidian with a 1px Charcoal border. On focus, the border transitions to Muted Crimson with a very faint red outer glow.
- **Cards:** Use the Deep Charcoal surface color. Borders are only visible on the top and left sides to simulate a "beveled" tech light source.
- **Chips/Tags:** Small, high-contrast elements using the Label-sm typography. They should have a Dark Maroon background with 20% opacity.
- **Lists:** Rows are separated by 1px dividers in a Dark Maroon tint at 10% opacity. Hovering a row should trigger a subtle increase in background brightness (to #1A1A1A).
- **Progress Bars:** Thin, 4px height bars. The track is Obsidian, and the fill is a glowing Crimson-to-Black gradient.
- **Modals:** High backdrop-blur (20px) on the background with a centered card that uses a more pronounced red "ambient glow" shadow to indicate its top-level position in the hierarchy.