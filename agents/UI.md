# UI sources

Read before building UI. Reuse the project's own components first, then take from here instead of writing from scratch. Find the row that fits the need and open one or two sources, not the whole list. These are approved: no need to ask before adding them or their packages.

## Components

| Need | Source |
| --- | --- |
| Product UI, design-system patterns | https://astryx.atmeta.com/components |
| Broad React search | https://21st.dev (community code) |
| Dashboards and charts for shadcn/ui | https://www.paneloui.com (free components) |
| Plain HTML/CSS or Tailwind elements | https://uiverse.io |
| Animated React, text and backgrounds | https://reactbits.dev, https://originkit.dev |
| Animated React and React Native, charts | https://beui.dev |
| Landing blocks and effects, shadcn-compatible | https://forgeui.in, https://magicui.design, https://ui.aceternity.com (free components) |
| AI chat, agent and voice UI | https://affectui.com, https://orbui.dev, https://www.cuedesign.space (also React Native, free part) |
| How design systems build a component | https://component.gallery (reference, not a package) |
| Templates, shaders, Figma files | https://horizonx.so |

## Motion and graphics

CSS transitions first. Reach for a library only when CSS can't do it.

| Need | Use |
| --- | --- |
| React UI motion | `motion` |
| Timelines, SVG, vanilla JS | `animejs` |
| Number tweens | `ola`, `shifty` |
| 2D canvas or vector | `konva`, `two.js` |
| 3D in HTML | `lume`, or a scene from https://spline.design |
| After Effects exports | `lottie-web` |
| Video from code | Remotion (paid license for some companies: check), Motion Canvas |
| Math and explainer video | Manim |
| GIF export | `gifenc` |

## Backgrounds and images

| Need | Source |
| --- | --- |
| Animated backgrounds | https://reactbits.dev/tools/background-studio |
| Shaders without dependencies | https://radiant-shaders.com (MIT) |
| SVG waves, blobs and patterns | https://haikei.app |
| Photo and video effects | https://reactbits.dev/tools/texture-lab |
| Recolor an image to the palette | https://lut.sh/app |
| Still backgrounds | https://backgrounds.supply/freebies (email sign-in: ask me to download) |

## Colors and fonts

- Tailwind scales: https://uicolors.app. Palette and fonts on a real page: https://www.realtimecolors.com.
- Fonts: https://fonts.google.com, https://www.fontshare.com. Self-host the files.

## Inspiration

Look here when setting a direction. Take the idea, never the code, copy or assets.

| Looking for | Source |
| --- | --- |
| Whole sites | https://recent.design (was Godly), https://craftwork.design/inspiration/websites, https://recordmee.com |
| Landing pages | https://www.landing.love |
| Navigation | https://www.navbar.gallery |
| Calls to action | https://www.cta.gallery |
| Designers' references and portfolios | https://designeer.xyz |

## Icons

One set per product: the project's own, else Lucide, else Phosphor. If neither fits: https://hugeicons.com (free Stroke Rounded set), https://reicon.dev, or https://icons.d2studio.dev for Solar, pixel or sticker styles. Brand logos: https://svgl.app.

## Skills

`better-typography` for type, `better-writing` for interface copy, `emil-design-eng` for interaction polish, `transitions-dev` for ready CSS transitions, `fixing-accessibility` and `fixing-motion-performance` before shipping. These may run alongside the one design skill. `interface-design` is a design skill for dashboards and apps.

Load one of these only when the task is exactly that:

| Task | Skill |
| --- | --- |
| See how the best products solve a UI question | `ui-research` |
| Drag, swipe or sheets | `gestures` |
| Several parts moving as one sequence | `choreograph` |
| Fix or review existing motion | `improve-animations` |
| Content that jumps while loading | `fix-layout-shift` |
| Web app on a phone | `mobile-native` |
| React Native or Expo motion | `animate-expo` |
| Stress a finished UI with extreme content and states | `break-ui` |

## Rules

- Free tiers only. Never buy, subscribe or sign up.
- Read copied code before adding it, check its license, and restyle it to the project's tokens.
- Match the stack. Don't add React to a project to use a component.
- At most one showpiece animation per screen, with a reduced-motion fallback.
