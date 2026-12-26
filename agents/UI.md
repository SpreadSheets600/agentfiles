# UI sources

Read before building UI. Reuse the project's own components first, then take from here instead of writing from scratch. These are approved: no need to ask before adding them or their packages.

## Components

| Need | Source |
| --- | --- |
| Product UI, design-system patterns | https://astryx.atmeta.com/components |
| Broad React search | https://21st.dev (community code) |
| Plain HTML/CSS or Tailwind elements | https://uiverse.io |
| Animated React, text and backgrounds | https://reactbits.dev, https://originkit.dev |
| Animated React and React Native, charts | https://beui.dev |
| Landing blocks, shadcn-compatible | https://forgeui.in |
| AI chat, agent and voice UI | https://affectui.com, https://orbui.dev |
| Templates, shaders, Figma files | https://horizonx.so |

## Motion and graphics

CSS transitions first. Reach for a library only when CSS can't do it.

| Need | Use |
| --- | --- |
| React UI motion | `motion` |
| Timelines, SVG, vanilla JS | `animejs` |
| Number tweens | `ola`, `shifty` |
| 2D canvas or vector | `konva`, `two.js` |
| 3D in HTML | `lume` |
| After Effects exports | `lottie-web` |
| Video from code | Remotion (paid license for some companies: check), Motion Canvas |
| Math and explainer video | Manim |
| GIF export | `gifenc` |

## Icons

One set per product: the project's own, else Lucide, else Phosphor. https://icons.d2studio.dev for Solar, pixel or sticker styles.

## Skills

`better-typography` for type, `better-writing` for interface copy, `emil-design-eng` for interaction polish, `transitions-dev` for ready CSS transitions, `fixing-accessibility` and `fixing-motion-performance` before shipping. These may run alongside the one design skill. `interface-design` is a design skill for dashboards and apps.

## Rules

- Free tiers only. Never buy, subscribe or sign up.
- Read copied code before adding it, check its license, and restyle it to the project's tokens.
- Match the stack. Don't add React to a project to use a component.
- At most one showpiece animation per screen, with a reduced-motion fallback.
