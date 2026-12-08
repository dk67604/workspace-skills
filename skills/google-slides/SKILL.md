---
name: google-slides
description: Create, edit, or review native Google Slides presentations for engineering reviews, architecture explanations, and project briefings.
---

Use the requested presentation or destination and an available Google Workspace integration that supports the operation, or the signed-in browser. Inspect the slide order, page dimensions, theme, layouts, object IDs, and speaker notes before editing. Preserve the supplied design and notes outside the requested changes.

Match the explanation to the audience. For engineering briefings, show relevant system boundaries, dependencies, evidence, and decisions. Keep diagrams, tables, and labels editable with native objects when practical. Use the professional-writing skill for clear wording and the instructional-diagrams skill when available for explanatory figures. Add source references and presenter cues to speaker notes where they help delivery.

For Slides API edits, use current object IDs and supported revision controls. Batch related changes in dependency order and inspect saved state after a conflict or uncertain response before retrying. Read or edit speaker notes through the slide's speakerNotesObjectId using supported text operations.

Render or view every changed slide at presentation size and scan the full deck for unintended changes. Check text fit, connector endpoints, chart labels and values, contrast, and reading order. Verify the saved slide order and requested count. Return the verified Google Slides URL. When a PowerPoint or PDF export is requested, inspect that exported artifact as well.

References include Google's [batch request guide](https://developers.google.com/workspace/slides/api/guides/batch) and [speaker notes guide](https://developers.google.com/workspace/slides/api/guides/notes).
