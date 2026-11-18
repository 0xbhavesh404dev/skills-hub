# Design System

> **Purpose:** A consistent and scalable design system for a beautiful, modern, accessible product.  
> **Status:** Reconstructed from the video preview. Exact color values are not legible enough in the footage; replace the token placeholders with approved values from the design source.

## 1. Brand identity

The preview names the brand **The Automation Guy** and describes its visual identity as reflecting simplicity, creativity, and technology. The accompanying brand statement is: “Empowering creators with AI tools, tutorials and automation.”

## 2. Color palette

Use semantic tokens consistently. The preview shows these roles and approximate swatch colors; the exact hex values are not reliably recoverable from the video.

| Token | Purpose | Source preview |
|---|---|---|
| `color-primary` | Primary actions and emphasis | Orange |
| `color-secondary` | Secondary brand color | Near-black |
| `color-background` | Main page background | Very light neutral |
| `color-surface` | Cards and raised surfaces | White / near-white |
| `color-success` | Successful states | Green |
| `color-warning` | Warning states | Amber |
| `color-error` | Error states | Red |
| `color-muted` | Muted text and controls | Slate gray |

```css
:root {
  /* TODO: replace with approved Figma/design-token values */
  --color-primary: #TODO;
  --color-secondary: #TODO;
  --color-background: #TODO;
  --color-surface: #TODO;
  --color-success: #TODO;
  --color-warning: #TODO;
  --color-error: #TODO;
  --color-muted: #TODO;
}
```

Do not rely on color alone to communicate status. Pair status colors with text, icons, or accessible labels.

## 3. Typography

The preview specifies **Inter** as the typeface. The following scale is transcribed from the visible table; validate it against the original design file.

| Style | Font size | Line height | Weight |
|---|---:|---:|---|
| H1 | 48px | 56px | Bold |
| H2 | 34px | 40px | SemiBold |
| H3 | 28px | 36px | SemiBold |
| H4 | 20px | 28px | Medium |
| Body | 16px | 24px | Regular |
| Caption | 14px | 20px | Regular |

## 4. Spacing

Use an 8px-based spacing system, including the 4px half-step shown in the preview.

`4px · 8px · 12px · 16px · 24px · 32px · 48px`

## 5. Border radius

The preview shows these radius options:

`4px · 8px · 12px · 16px · 24px · 9999px (full)`

Use smaller radii for controls and larger radii for cards or prominent containers. Use the full radius for pills and circular elements.

## 6. Components

The preview illustrates the following reusable component states. Implement and document their interaction states as well as their appearance.

### Buttons

- Primary
- Secondary
- Ghost

Required states: default, hover, focus-visible, active, disabled, and loading where applicable.

### Input field

- Label and optional helper text.
- Placeholder and entered value.
- Error and disabled states.
- Accessible name and validation message.

### Badges

- Default
- Success
- Warning
- Error
- Info

## 7. Icons

The preview specifies **Lucide React**. Use consistent stroke weight and sizing. Decorative icons should be hidden from assistive technology; meaningful icons need accessible labels.

## 8. Responsive breakpoints

The preview shows these device groups. Confirm the exact breakpoint boundaries with the design implementation.

| Device | Preview label |
|---|---|
| Mobile | Below 640px |
| Tablet | 640px–1024px |
| Laptop | 1024px–1440px |
| Desktop | Above 1440px |

## 9. Accessibility checklist

- Maintain readable contrast for text, controls, and focus indicators.
- Support keyboard navigation and visible focus states.
- Use semantic HTML and correctly associated form labels.
- Respect reduced-motion preferences.
- Provide text alternatives for meaningful icons and images.
- Test responsive layouts at narrow widths and browser zoom levels.
