---
name: analytical-sql
description: Write and verify read-only SQL for inventory, shipment, supplier, and demand analysis.
---

Confirm the SQL dialect, table definitions, reporting calendar, and grain of the result. Select explicit columns and use bound parameters where supported. Test filters on a bounded date range. Aggregate facts to a common grain before joining when needed. Check key uniqueness, unmatched records, and row counts before trusting totals.

Return the query with its input parameters, output grain, assumptions, and a reconciliation against known totals or a source sample. When the user wants to learn the tool, show which part to change for the next period or segment and how to check the result.
