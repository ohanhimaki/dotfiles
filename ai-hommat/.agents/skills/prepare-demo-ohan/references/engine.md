# Author a portable presentation

Work in a fresh directory. Use [the empty shell](../assets/engine.html)
directly or write just these five slots in a new UTF-8 file and assemble it
with [build.py](../scripts/build.py). Keep the exact opening tags. Replace
the placeholders and set the language. UI strings support Finnish and English;
localize `words()` calls in the output for other languages.

```html
<html lang="en">
<title>…</title>
<style id="design">
/* Define this deck's typography, colors and composition here. */
</style>
<main>
  <section>
    <h1>…</h1>
    <template>Safe presenter cues. Plain text, with line breaks.</template>
  </section>
</main>
<script id="interactions"></script>
```

```sh
python scripts/build.py draft.html --out talk.html
```

Only the five slots survive assembly. Keep one direct section per slide,
with an `h1`, `h2` or `data-title` for the index. Use unique IDs. Escape
source text; no secrets even in comments. No imports, URLs for assets or
network requests. The output is now editable and self-contained. To update
an existing engine after checking for custom changes outside the slots:
`python scripts/build.py talk.html --refresh`. This replaces the shell.
Without Python, copy the shell to the destination and edit the slots in place.

## Diagrams

For relationships, lineage, sequences, states or models write Mermaid in
the slide. Keep an accessible equivalent in `alt`. For example:

```html
<script type="text/plain" data-mermaid>
flowchart LR
  Input --> Transform --> Result
</script>
<img alt="Transform converts input into the result.">
```

Use the exact adjacent pair above. Size the image in `#design`. Check for a
local `MERMAID_JS` environment variable or an installed trusted bundle
(`mermaid/dist/mermaid.min.js` or `markdown-preview.nvim/app/_static/mermaid.min.js`).
Build with
`--mermaid-js PATH/mermaid.min.js` or `MERMAID_JS` (Mermaid 10+ browser bundle)
and Python Playwright with Chromium, optionally `--channel msedge`. Render
only trusted, authored plain syntax. The renderer runs offline; the file keeps
the source and an inert SVG image. Re-render with the flag after **every**
source change; plain refresh preserves cached images. Inspect labels, arrow
direction and scale. Split crowded graphs. Never send diagrams to a service.
If the renderer is missing, use an approved local Mermaid CLI to pre-render
or draw a semantic inline SVG and disclose the fallback. Use custom SVG when
the audience needs selectable nodes or precise transitions.

## Stage and interaction contract

The stage is 1600 × 900, uniformly fitted and centered. Keep the bottom
70 px clear for navigation. Use stage pixels, not viewport units. Avoid
fixed overlays. Override `--ink`, `--paper`, `--accent` in `#design`. For an
optional second palette add `data-theme-toggle` to a section and style
`:root.dark`. Never rely on color alone.

- Use `data-step="1"` through consecutive positive numbers on descendants
  to reveal in place, reserving their space. All are visible in print.
- For a custom process use `<section data-stages="5">` and
  `window.deck.goStep(0)` through `goStep(4)` to sync both windows.
  Use `window.deck.show(zeroBasedIndex, step)`, `next()`, `prev()` or `reset()`.
  Attach listeners in `#interactions` to each relevant section for `deckshow`
  (`event.detail.step`) and `deckreset`. Initialize once there, too. The first
  show occurs before this script. Keep custom state until reset. Use native
  buttons, labels and form fields. Provide an on-slide reset for controls.
- Arrow keys and Space move through reveals and slides. Home/End jump.
  O or ? opens the index and help. F toggles fullscreen. R resets this slide.
  Shortcuts yield to focused components; Escape releases focus. T switches a defined theme.
  For interactive graphics provide accessible controls or handle keyboard
  events locally. Avoid auto-advance.
- P opens a second window with synchronized notes, slide and step number,
  next title and remote navigation. Test before sharing only the audience
  window. If popups are blocked, allow a user-triggered window or supply
  rehearsal cues in chat. Keep sensitive research outside both surfaces.

## Verify the actual delivered file

Open `file:` offline. Walk every slide and interaction, including reverse,
reload, reset, notes, focus, overview, fullscreen and any themes. Check network
requests, console, legibility, bounds and PDF pages. Inspect screenshots in
sequence, then at 1280×720, 1366×768 and 1920×1080. Check degraded operation
without live access. Report unavailable checks. For automated smoke tests see
[check.py](../scripts/check.py); add assertions for this talk's outcomes.
Only consult the [BI](../examples/bi.html) or [workflow](../examples/workflow.html)
benchmark if you need a specific composition or interaction pattern.

```sh
python scripts/check.py talk.html --output fresh-directory
```

For system Edge add `--channel msedge`. With no channel, Playwright uses
its own Chromium. Inspect the saved PNGs and PDF. The smoke test checks
element bounds and page count; review line breaks and visual overlaps by eye.
