# Global design guide

My default for my own apps and dashboards. Order of authority: what I ask for in the chat, then the project's `DESIGN.md`, then the existing UI's conventions, then this file, then any design skill. For other products, propose a direction first. Skills supply method and checks. Where one bans glass, rounding, symmetry or bento, this file wins.

## Character

Calm, minimal, clean, rounded, symmetric. It should feel quiet at first glance and precise up close.

- **Calm:** few elements, generous space, low-chroma surfaces, one accent used rarely. If a screen feels busy, remove something before restyling it.
- **Symmetric:** balanced around a clear axis, with equal margins, equal gaps and matching paddings. Break symmetry only to point at the one thing that matters.
- **Rounded:** soft containers and controls. Nested radius: outer = inner + padding.
- **Bento:** group related content in tiles on one grid with one gap size. One idea per tile. Tile size follows importance, never three identical cards by reflex. No cards inside cards.
- **Obsidian glass:** the signature material. Dark, nearly opaque, with a hairline edge and a faint top highlight.
- **Technical line drawing:** the signature illustration. Flat 2D engineering style made of thin straight lines.

One signature leads per screen. The others stay in support or stay out.

## Concept first

Settle this before any layout. A list of data ("spending, upcoming, categories") only ever produces a grid of cards.

1. **Question:** write the one question the user opens the screen to answer, in their words and at their moment. "How much must I keep until payday?", not "monthly spending".
2. **Answer:** the largest thing on screen states the answer, not the data behind it. "Free after 4pm", not "Today's schedule".
3. **Reference:** pick a real object from the product's world, such as a calculator, receipt or calendar. A good one decides the layout, type, interaction and motion. If it only gives colors, pick another. It shapes the structure. The character above still sets the finish.
4. **Directions:** when showing options, keep the same real data in each and change the reference. The same layout in new colors is one direction.
5. **Moments:** list the states where the question changes, such as all paid, first run or the day before a deadline, and change the answer and its words to fit. Never leave a dead $0.00.

### Redesigning an existing screen

- **Before:** list every action, data source and state, including empty. After, every one still works, or I agreed to drop it.
- **Compare directions by task:** finish the same real task in each, such as canceling a trial before it renews. Is the deadline visible, the action findable, the result clear, and does the total update?

## Tokens

Change `--hue` and `--accent` per product and keep the rest. Every neutral shares one hue. Add a token instead of hardcoding a value.

```css
:root {
  color-scheme: light dark;
  --hue: 250;
  --bg: light-dark(oklch(0.975 0.003 var(--hue)), oklch(0.15 0.006 var(--hue)));
  --surface: light-dark(oklch(0.995 0.001 var(--hue)), oklch(0.19 0.007 var(--hue)));
  --surface-2: light-dark(oklch(0.95 0.004 var(--hue)), oklch(0.225 0.008 var(--hue)));
  --text: light-dark(oklch(0.22 0.01 var(--hue)), oklch(0.94 0.004 var(--hue)));
  --muted: light-dark(oklch(0.47 0.012 var(--hue)), oklch(0.74 0.008 var(--hue)));
  --line: light-dark(oklch(0.22 0.01 var(--hue) / 0.1), oklch(1 0 0 / 0.09));
  --accent: light-dark(oklch(0.5 0.14 var(--hue)), oklch(0.75 0.12 var(--hue)));
  --danger: light-dark(oklch(0.5 0.18 27), oklch(0.72 0.15 27));
  --success: light-dark(oklch(0.48 0.11 150), oklch(0.75 0.12 150));
  --glass: light-dark(oklch(0.985 0.002 var(--hue) / 0.88), oklch(0.19 0.007 var(--hue) / 0.88));
  --glass-edge: light-dark(oklch(1 0 0 / 0.7), oklch(1 0 0 / 0.07));

  --r-control: 10px;
  --r-card: 18px;
  --r-panel: 24px;
  --ease-out: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-in: cubic-bezier(0.5, 0, 0.75, 0);
}
.glass {
  background: var(--glass);
  backdrop-filter: blur(24px) saturate(1.2);
  border: 1px solid var(--line);
  box-shadow: inset 0 1px 0 var(--glass-edge), 0 12px 32px -12px oklch(0.1 0.02 var(--hue) / 0.35);
}
```

- **Glass:** 88% opacity keeps `--text` and `--muted` above 4.5:1 over any backdrop. Below that, use `--text` only and measure it. Use glass for things that float (nav, menus, dialogs, a dock, a hero panel), not for every tile. Never put glass on glass.
- **Spacing:** 4px base, using 4, 8, 12, 16, 24, 32, 48, 72 and 112.
- **Type:** one family, or two with clearly different jobs. Four or five sizes and two weights. Body 16px, line height 1.5, lines of 45 to 75 characters. Sentence case.
- **Icons:** one set, one stroke width. No emoji as icons.

## Line drawings

- Flat orthographic views (front, side, top, section) in SVG, using `currentColor` or `--muted`.
- Straight segments at 0, 45 and 90 degrees. Curves only where the real object has one.
- At most three stroke weights: outline 1.5px, detail 1px, guides and dimensions 0.75px. Set `vector-effect: non-scaling-stroke`.
- Draw the real product, structure or flow. Dimension lines and labels carry true values. Leave them out if there is nothing true to say.
- SVG text shrinks with the drawing. Enlarge labels on small screens so they render at 12px or more.
- At most one part takes the accent. Lines may draw themselves in once, never on a loop.

## Layout and polish

1. **Few alignment lines.** Share left edges and axes. Every new edge needs a reason.
2. **Hang the punctuation.** Opening quote marks and bullets sit outside the text edge, so lines start on one line.
3. **Highlights stick out.** Hover and selection backgrounds extend past the text by their own padding, so the text itself stays aligned.
4. **Buttons stay on one line.** Shorten the label or widen the button, never wrap it.
5. **Nothing scrolls sideways** at 320px and up. Wide tables and code scroll inside their own box.
6. **Full-height screens use `svh`,** with `dvh` only when the layout must track the browser bar.
7. **No thin small text.** Under 18px use weight 400 or more. Nothing under 12px.
8. **Numbers:** `tabular-nums` where they line up or change, `slashed-zero` in code and IDs.
9. **Gradients are eased.** Interpolate `in oklab` with extra stops, so there is no hard band or grey middle.
10. **Shadows take the hue of the surface under them,** never pure black on colour.
11. **Fade overlapping things as a group:** opacity on the parent, not on each child.
12. **Say urgency in words,** such as "Payment due today". Colour only supports it.
13. **Keep the focus ring:** visible, 2px, offset, on `:focus-visible`.
14. **Before publishing a page:** title, description, 1200×630 preview image, favicon and `theme-color`.

## Interaction laws

- **Fitts:** frequent and important actions are large and near where the hand or pointer already is.
- **Hit areas:** at least 44×44px on touch and 32px with a pointer, even when the icon is smaller.
- **Hick:** one primary action per view. Fold rare options away.
- **Miller:** chunk long lists, forms and numbers into groups of about five.
- **Doherty:** acknowledge input within 100ms and finish within 400ms. If it takes longer, show a skeleton or real progress.
- **Postel:** accept messy input (spaces, formats, paste) and normalize it. Never clear a form on error.
- **Jakob:** standard patterns for navigation, forms and shortcuts. Be original in the look, not in how it works.
- **States:** design empty, loading, error, success, long text, hover, focus, pressed and disabled.

## Motion

Motion explains what changed. It stays calm, quick and interruptible.

**Frequency of use decides first:**

| How often | Motion |
| --- | --- |
| Constantly (typing, shortcuts, command menu) | None |
| Many times a day (menus, tabs, toggles) | 100 to 150ms |
| Sometimes (dialogs, panels, page changes) | 200 to 300ms |
| Rarely (first run, success) | Up to 600ms, a little delight allowed |

- **Slow in, slow out:** enter with `--ease-out`, leave with `--ease-in` at about 75% of the time. Linear only for progress.
- **Squash and stretch:** press to `scale(0.97)`. No rubbery bounce.
- **Anticipation:** a small cue before a large or destructive change, such as a hover lift or hold to confirm.
- **Staging:** one thing moves at a time. Dim or still everything else.
- **Pose to pose:** design the start and end states first, then use transitions that can reverse midway.
- **Follow through:** children settle 20 to 40ms after their container. At most five staggered items.
- **Arcs:** things that travel far follow a slight curve. Short moves go straight.
- **Secondary action:** one small supporting detail, such as an icon turning with its panel.
- **Exaggerated feedback:** make success and error unmistakable, and keep routine feedback subtle.
- **Solid drawing:** one light direction, consistent depth. Popovers grow from the control that opened them.
- **Appeal:** if it does not add clarity or calm, remove it.
- **Performance:** animate `transform` and `opacity`, aim for 60fps in the UI. Rendered video and canvas never drop below 24fps.
- **`prefers-reduced-motion`:** go straight to the end state or use a short fade.

## Never

Purple gradients, neon glows, gradient text, emoji icons, floating blobs, tiny uppercase labels, badges for decoration, a border around everything, fake numbers or testimonials, vague marketing copy.

## Check before done

Render at 375px and 1440px in each theme and look at the result. Then confirm:

1. The main action is obvious in three seconds, and the screen feels calm.
2. Margins, gaps and nested radii match. Edges line up.
3. Text contrast is at least 4.5:1, including on glass.
4. It works with only the keyboard and with long or missing content.
5. Nothing on the Never list slipped in.
6. Swap test: change the labels to another kind of app. If the screen still makes sense, the design is a template: go back to the reference.

Fix what fails, then name anything left unchecked.
