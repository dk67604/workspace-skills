---
name: google-docs
description: Create, edit, or review native Google Docs documents such as engineering designs, RFCs, runbooks, and project reports.
---

Identify the target document, audience, and requested changes. Use an available Google Workspace integration that supports the operation or the signed-in browser. Inspect the current document, including relevant tabs, headings, tables, links, comments, and suggestions. Follow the user's requested editing or suggestion mode and preserve the author's meaning and formatting outside the edited passages.

For engineering documents, make the problem, constraints, decisions, and operational steps easy to find. Use native heading styles, structured tables, and descriptive links. Keep code, commands, identifiers, and references accurate. Apply the supplied template and destination when creating a document.

When using the Docs API, read current content and revision information before constructing edits. Target the relevant tab and ranges. Account for index shifts by applying independent text edits from later positions to earlier ones. Use supported revision controls for edits based on a prior read and refresh the document after a conflict. After an uncertain write result, inspect the saved content before retrying a creation or insertion.

Reopen or reread the saved document and verify the requested content, structure, links, and formatting. Review the rendered layout when tables, figures, or pagination matter. Return the verified document URL and report any access or formatting limitations affecting use.

References include Google's [Docs API best practices](https://developers.google.com/workspace/docs/api/how-tos/best-practices) and [document batch updates](https://developers.google.com/workspace/docs/api/reference/rest/v1/documents/batchUpdate).
