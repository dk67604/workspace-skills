---
name: power-query
description: Build or document refreshable Excel and Power BI imports from recurring CSV, Excel, or ERP exports.
---

Define the expected files, columns, types, and key fields. Preserve identifiers with leading zeros as text and parse dates and numbers using the source locale. Keep source imports distinct from reusable transformation steps. Parameterize file locations when they vary by user or environment. Surface missing columns, type errors, and rejected records.

For folder imports, filter to expected files before combining them and retain the source filename for troubleshooting. Verify a refresh against a second sample when available. Reconcile input and output counts and quantities, including intentional exclusions. Give the user the exact refresh steps and how to spot an incomplete import. If the active tool cannot create or refresh queries, deliver the transformation steps or M code and identify what remains unverified. [Microsoft Learn guide to combining CSV files](https://learn.microsoft.com/en-us/power-query/combine-files-csv)
