---
name: Skills Catalogue
description: A rack of seed packets. Type one sentence, grow a real thing.
colors:
  ground: "#b9e36c"
  ink: "#123b22"
  ink-deep: "#0a2414"
  white: "#ffffff"
  red: "#d4301c"
  violet: "#5b3fa8"
  marigold: "#ffb81c"
  blue: "#1668ac"
  leaf: "#2c8a45"
  leaf-light: "#55b04c"
  ground-tint: "#e6f5c6"
  ground-pale: "#eef8dc"
  placeholder: "#55705f"
typography:
  display:
    fontFamily: "'Jost Variable', Futura, 'Century Gothic', sans-serif"
    fontSize: "clamp(2.6rem, 6.6vw, 6rem)"
    fontWeight: 750
    lineHeight: 0.94
    letterSpacing: "-0.025em"
  packet-lead:
    fontFamily: "'Jost Variable', Futura, 'Century Gothic', sans-serif"
    fontSize: "clamp(2.9rem, 4.4vw, 4.1rem)"
    fontWeight: 750
    lineHeight: 0.9
    letterSpacing: "-0.025em"
  headline:
    fontFamily: "'Jost Variable', Futura, 'Century Gothic', sans-serif"
    fontSize: "clamp(2.2rem, 4.4vw, 4rem)"
    fontWeight: 750
    lineHeight: 1
    letterSpacing: "-0.025em"
  packet-small:
    fontFamily: "'Jost Variable', Futura, 'Century Gothic', sans-serif"
    fontSize: "clamp(1.5rem, 2vw, 1.85rem)"
    fontWeight: 750
    lineHeight: 1
    letterSpacing: "-0.025em"
  body:
    fontFamily: "'Jost Variable', Futura, 'Century Gothic', sans-serif"
    fontSize: "1.1875rem"
    fontWeight: 450
    lineHeight: 1.5
  body-large:
    fontFamily: "'Jost Variable', Futura, 'Century Gothic', sans-serif"
    fontSize: "1.3125rem"
    fontWeight: 450
    lineHeight: 1.5
  note:
    fontFamily: "'Jost Variable', Futura, 'Century Gothic', sans-serif"
    fontSize: "1.0313rem"
    fontWeight: 450
    lineHeight: 1.35
  action:
    fontFamily: "'Jost Variable', Futura, 'Century Gothic', sans-serif"
    fontSize: "1.3125rem"
    fontWeight: 700
    lineHeight: 1
  code:
    fontFamily: "ui-monospace, SFMono-Regular, Menlo, monospace"
    fontSize: "1rem"
    fontWeight: 500
    lineHeight: 1.7
rounded:
  foot: "0.15rem"
  packet: "0.4rem"
  field: "0.5rem"
  pill: "99rem"
components:
  button-primary:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.white}"
    typography: "{typography.action}"
    rounded: "{rounded.pill}"
    padding: "1.05rem 1.6rem"
  button-primary-hover:
    backgroundColor: "{colors.ink-deep}"
  idea-field:
    backgroundColor: "{colors.white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.field}"
    padding: "0.8rem 1rem"
  packet-red:
    backgroundColor: "{colors.red}"
    textColor: "{colors.white}"
    rounded: "{rounded.packet}"
  packet-violet:
    backgroundColor: "{colors.violet}"
    textColor: "{colors.white}"
    rounded: "{rounded.packet}"
  packet-marigold:
    backgroundColor: "{colors.marigold}"
    textColor: "{colors.ink}"
    rounded: "{rounded.packet}"
  packet-blue:
    backgroundColor: "{colors.blue}"
    textColor: "{colors.white}"
    rounded: "{rounded.packet}"
  planned-band:
    backgroundColor: "{colors.white}"
    textColor: "{colors.ink}"
    padding: "0.6rem 1.1rem"
  packet-back:
    backgroundColor: "{colors.white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.foot}"
    padding: "clamp(1.75rem, 5vw, 4.5rem)"
  your-part:
    backgroundColor: "{colors.ground-tint}"
    textColor: "{colors.ink}"
    rounded: "{rounded.packet}"
    padding: "0.6rem 0.9rem"
  code-block:
    backgroundColor: "{colors.ink-deep}"
    textColor: "{colors.ground-pale}"
    typography: "{typography.code}"
    rounded: "{rounded.field}"
    padding: "1.1rem 1.25rem"
---

# Design System: Skills Catalogue

## Overview

**Creative North Star: "The Seed Packet Rack"**

A skill is a seed packet: type one sentence, grow a real thing. The site is a spring-green shop wall with one dark rail across it, and saturated paper packets hanging from that rail. Each packet carries a plant, and the plant's bloom is the thing the visitor ends up holding.

The look is printed paper, not software: solid colour, big geometric letters, flat drawings, a punched hole at the top and a crimped seal along the foot. Detail goes where it explains something. The one photographic element is a real screenshot of a finished app, because that is the proof.

The available skill takes the large packet and owns the only action. Planned skills hang beside it, smaller and plainly marked. The signature interaction belongs to the metaphor: the plant grows as the visitor types.

**Key Characteristics:**
- Spring-green ground with ink green for text, the rail, stems and buttons.
- One solid paper colour per packet.
- Heavy, tight Jost headlines over readable Jost body text.
- Flat plant drawings whose bloom is the finished thing.
- One large ready packet, smaller planned packets.

## Colors

A bright garden-shop palette: one green wall, one near-black green, four strong papers.

### Primary
- **Spring Ground** (`ground`): the page background, scrollbar track, dark-section headings, and green details inside the drawings.
- **Ink Green** (`ink`): all text on light surfaces, the rail, stems, device frames, dividers, the developer section and the main button.

### Secondary
- **Packet Red** (`red`): iPhone app packet, and the caret in the idea field.
- **Packet Violet** (`violet`): Website packet.
- **Packet Marigold** (`marigold`): Apple TV app packet, and petals.
- **Packet Blue** (`blue`): Command-line tool packet.

### Tertiary
- **Leaf** (`leaf`) and **Young Leaf** (`leaf-light`): plant drawings only. Young Leaf colours the two leaves that appear as the visitor types.

### Neutral
- **White** (`white`): text on red, violet, blue and ink; the idea field; the planned band; the back of the packet.
- **Deep Ink** (`ink-deep`): button hover and code blocks.
- **Pale Ground** (`ground-pale`): text in the developer section.
- **Ground Tint** (`ground-tint`): the "Your part" note in the steps.
- **Placeholder Green** (`placeholder`): example text in the idea field.

### Named Rules

**The One Paper Rule.** A packet is one solid colour, set once as `--paper`. The top edge on the packet's back repeats it, so front and back read as the same packet.

**The Marigold Rule.** Text on marigold is ink green (7.24:1). White on marigold is only 1.73:1. The other three papers take white text (red 4.95:1, blue 5.82:1, violet 7.72:1).

## Typography

**Display and Body Font:** Jost Variable (with Futura, Century Gothic, sans-serif), self-hosted.
**Code Font:** the system monospace stack, used only in code blocks.

One geometric family does everything. Contrast comes from weight and size, not from a second typeface.

### Hierarchy
- **Display** (750, `clamp(2.6rem, 6.6vw, 6rem)`, 0.94): the two-line home headline.
- **Packet Lead** (750, `clamp(2.9rem, 4.4vw, 4.1rem)`, 0.9): the skill name on the large packet. On its own page it grows to `clamp(3.2rem, 9vw, 6rem)`.
- **Headline** (750, `clamp(2.2rem, 4.4vw, 4rem)`, 1): section headings. The developer section steps down to a 3rem maximum and the packet back to 2.6rem.
- **Packet Small** (750, `clamp(1.5rem, 2vw, 1.85rem)`, 1): names on the smaller packets, with room reserved for two lines so the text beneath lines up.
- **Body Large** (450, 1.3125rem, 1.5): the explanation section.
- **Body** (450, 1.1875rem, 1.5): everything else, held to 60ch.
- **Note** (450, 1.0313rem, 1.35 to 1.4): requirements and help beside the action.
- **Action** (700, 1.3125rem, 1): button text.
- **Code** (500, 1rem, 1.7): developer commands.

### Named Rules

**The Heavy Head Rule.** Every heading is weight 750 with -0.025em tracking and balanced wrapping. Labels, buttons and standalone links use 600 to 700; body text and notes stay at 450.

## Layout

Content sits in a centred column (`min(100% - 2.5rem, 84rem)`). The rail is the exception: it runs the full width of the window, behind the packets.

The home rack is two columns, 1.08 to 1, with a 2rem gap: the lead packet at left, then three equal small packets with 1.25rem gaps. Below the rack, sections use a 1.1 to 1 split with a 4rem column gap, heading at left and prose at right. The packet back uses 1 to 2.1. Section padding is generous and fluid (`clamp(5rem, 10vw, 9rem)` for the explanation, `clamp(3.5rem, 7vw, 6rem)` for the developer section).

- **At 70rem and below:** the lead packet takes the full width, with the three small packets in a row beneath.
- **At 46rem and below:** everything is one column. The plant moves under the form, and a small sprout beside the label grows in its place while the visitor types. Small packets turn sideways, with text left and plant right.
- **On touch devices without hover:** the main button becomes "Send this to my Mac", because skills run on a Mac.

## Elevation & Depth

Packets hang in front of the wall, so they cast one soft, green-tinted shadow downward. Everything inside a packet is flat print.

### Shadow Vocabulary
- **Hanging paper** (`box-shadow: 0 1.4rem 2.2rem -.6rem rgb(18 59 34 / .42)`): packets and the packet back. Nothing else.

### Named Rules

**The Paper Only Rule.** If it is not a sheet of paper, it has no shadow. Buttons, fields, bands and drawings stay flat.

## Shapes

Paper is nearly square: packets have softly cut top corners (0.4rem) and a tighter foot (0.15rem). Fields and code blocks are slightly rounder (0.5rem). The main button is a full pill, the roundest thing on the packet, so it reads as the thing to press.

Two paper details make a rectangle a packet. The hang hole is a 4.2rem by 0.9rem slot at the top centre, showing the ink rail with a sliver of ground above and below. The crimped seal is a 0.8rem strip of fine dark ticks along the foot.

Drawings use solid fills, thick ink stems (20 units) and rounded line ends. Leaves are simple pointed curves.

## Components

### Buttons
Solid and obvious, with one per packet.
- **Primary:** ink pill, white bold text, padding 1.05rem by 1.6rem.
- **Hover / active:** darkens to Deep Ink and lifts 2px; pressing pushes it down 1px. Background 0.2s, movement 0.3s on the shared ease.
- **Text button:** underlined, weight 600, inherits the paper's text colour. Used for the copy alternatives. Hidden until JavaScript can make it work.
- **Focus:** 3px outline in the current text colour, offset 4px.

### Inputs
The idea field finishes a sentence that its label starts ("I want an iPhone app that").
- **Style:** white, borderless, 0.5rem corners, red caret, vertical resize only.
- **Focus:** a 4px ink outline tight to the edge.
- **Placeholder:** a real example idea, never an instruction.
- **Around it:** what the skill needs sits between the field and the button, so nobody starts without seeing it.

### Navigation
A plain row: site name at left, two links at right, weight 650. Underlined on hover only. No bar, no background.

### Seed packet (signature)
- **Lead packet:** name, one-sentence summary, idea field, needs, button, and a tall plant at right.
- **Small packet:** name, summary, status band, plant. It links to its own page only when ready.
- **Status band:** white, ink text, "Not ready yet". It runs edge to edge on wide screens and becomes a small tag on narrow ones.

### Growing plant (signature)
The `--grow` value runs from 0 to 1 as the idea reaches 36 characters. The phone starts at 74% size with a 5 degree lean, then grows to full size, straightens and lifts 0.8rem; two new leaves unfold. The stem and lower leaves are visible from the start, so it reads as a plant before anyone types. Movement takes 0.9s on `cubic-bezier(.16, 1, .3, 1)`. On load the plant comes up from the packet's foot once (1.1s). With reduced motion, the entrance and the easing are off and the plant simply changes state.

### Packet back
A skill's own page shows the front of the packet, then a white back with a thick top edge in the packet's colour. It holds three sections divided by 2px ink lines: what you need, what happens, good to know. The steps are numbered in paper-coloured discs because their order matters, and each step ends with a tinted "Your part" note.

### Adding a skill packet

Each skill is one Markdown file in `site/src/content/skills/`. The file name is both the page address and the skill's folder name in the repo. If an existing colour and plant suit it, that file is enough for a packet to appear. A ready skill also needs the checks below.

1. **Choose the colour.** Set `colour` to `red`, `violet`, `marigold` or `blue`, and avoid the colour of the packet beside it. For a new one, add the variable in `:root`, add its `--paper` class in `global.css`, and add its name to the list in `content.config.ts`. Text on it must reach 4.5:1; decide white or ink before drawing.
2. **Draw the plant.** Set `art` to an existing plant, or add a branch in `Art.astro` and its name in `content.config.ts`. The bloom is the finished thing the person will have: a browser window in petals, a TV on a stem, a terminal on a cactus. Use the 240 by 300 drawing area and run the stem well past the bottom (the current ones end at 520 or lower) so it still reaches the foot when the plant is raised. Use flat fills from the palette, ink for stems and device frames, and leaf green for leaves.
3. **Set the order.** `order` sorts the rack. The lowest number becomes the large lead packet and must be ready, or the build stops.
4. **Mark it planned or ready.**
   - `status: planned` needs only the name, summary, colour, art and order. It gets the "Not ready yet" band, no link and no page.
   - `status: ready` is for a skill whose folder exists in the repo and works. It also needs `needsShort`, `ideaLabel`, `ideaExample`, `goal`, `needs`, `steps` and `limits`. It loses the band, links to its own page and gets the idea field there.

**Check when a second skill becomes ready or a fifth packet is added.** These are limits of the current build, not design rules:
- Only the phone plant grows with typing and has a tall layout for the lead packet and skill page. Any other plant needs both built first. The phone plant also shows one fixed app screenshot.
- The step numbers and the button's focus outline are white, which fails on marigold. Fix both before making a marigold skill ready.
- The rack has three small columns, so a fifth packet wraps to a second row with no rail behind it.
- The home page link to "making an iPhone app", the developer install commands, and the Mac wording beside the button are written for the first skill.

## Do's and Don'ts

### Do:
- **Do** make the bloom the finished thing, recognisable without its label.
- **Do** keep one packet large, with the only primary button in the rack.
- **Do** label every planned skill "Not ready yet" in the white band.
- **Do** show needs and cost beside the button, before the visitor starts.
- **Do** use ink text on marigold and white text on red, violet and blue.
- **Do** use real screenshots of things made with the skill.
- **Do** keep the page complete without JavaScript and calm with reduced motion.

### Don't:
- **Don't** turn the rack into a searchable grid of identical cards.
- **Don't** put white text on marigold.
- **Don't** add shadows to anything but paper, and don't use hard offset shadows.
- **Don't** shade or texture the plant drawings; they are flat print.
- **Don't** give a planned skill a button or a link.
- **Don't** add a second typeface for headings.
