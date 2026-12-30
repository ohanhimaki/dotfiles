# Direct the viewer's attention

Draft the most revealing moment first. Can someone in the back row point
to what changed? Build just enough context to make that moment intelligible.

## Pick a form from the question

| What the audience needs | Try | Check |
|---|---|---|
| Where does this number come from? | Trace one row on a lineage graph. Reveal the join or calculation. | Can they reproduce the number? |
| What is reused? | A small model with keys, cardinalities and one shared instance highlighted. | Does changing context preserve the same identity? |
| When is it final? | Sequence across client, service and storage. Pause between acknowledgement and commit. | What would a failed write undo? |
| Which rule changed? | Matched before/after inputs, a readable diff or two aligned timelines. | Only one decisive difference? |
| Who acts next? | Swimlanes or a stepped process. Pass the actual artifact across the boundary. | Is a human gate visible? |
| How do I perform it? | Live tool, command or annotated code excerpt. Zoom to the lines that explain the outcome. | Could they repeat it? |
| What if…? | One variable, stable examples, immediate dependent values and reset. | Does the result differ for a meaningful reason? |
| Where was that again? | Jump map, searchable shortcuts or a file tree with a return path. | Can a returning user skip familiar material? |

These are starting points. For a technical audience expose the mechanism
that changes the result. For practitioners foreground the consequence and
show how they recognize it. For a proposal make the assumptions visible.

## Choreograph the switch

Give the audience one thing to watch. Put setup, safe inputs, exact navigation,
expected observation, recovery and return cue in presenter notes. Use the
real surface if available. If access is uncertain, make the dependency clear,
prepare an independent fallback and label any simulation. On return, use the
same number, phrase or object to reveal what the tool concealed.

Example: a row appears instantly. Show that action live. On return freeze the
row above a write timeline; advance manually to a failed write. Compare the
row and stored value. Only show rollback as real if the evidence supports it.
Don't manufacture an outage. Time the switch and recovery separately.

## Compose at presentation scale

Choose a type scale, spacing rhythm and accent with one consistent meaning.
Start around 32 px for body text on a 1600 × 900 stage. Check at 1280 × 720.
Use contrast of at least 4.5:1 for normal text and 3:1 for large text. Pair
color with labels or shapes. Make the largest object the point of the slide.
Alternate distance: map, close-up, action, consequence. A full-width plot, a
single sentence or a terminal can carry a slide. Break up repeated card grids,
badges, nested panels and prose. Remove chrome that competes with the subject.

Use the audience's language for controls, diagrams, accessible names and notes.
Give every diagram a readable equivalent. Keep focus visible. Let the presenter
advance reasoning one step at a time. Honor reduced motion. For a simulation,
derive all dependent views from one state and test the boundary and reset.
Reserve disclosures for genuinely optional reading. Keep timing, rehearsal
instructions, source inventories and diagnostics off the projected surface.
