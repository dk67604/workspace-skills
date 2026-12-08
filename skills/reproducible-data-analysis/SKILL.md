---
name: reproducible-data-analysis
description: Clean, explore, and analyze datasets using Python or R scripts and notebooks that others can rerun.
---

Identify the question, source files, observation grain, units, and intended output. Use the project's existing language and environment. Python with pandas or R with the team's existing packages can support tabular analysis. Use a notebook when the user needs an exploratory or teaching walkthrough and a script when the recurring workflow calls for it.

Preserve the input files and record how derived data was produced. Check column types, keys, duplicates, missing values, dates, and units before calculating. Keep identifiers as text where numeric conversion would lose information. Make exclusions, imputations, and join behavior explicit and reconcile totals before and after transformations.

For statistical work, state the relevant assumptions, distinguish independent observations from repeated measurements, and report uncertainty where supported. Label exploratory findings and keep conclusions within what the data supports. Use an appropriate plotting library for static figures and the D3 skill for requested web interactions.

Run the script from a clean process or the notebook from a fresh kernel in cell order. Record input paths, parameters, package dependencies, and the rerun command needed to reproduce the result. Apply the selected profile's output destination. Check an independently calculated result or source total and report execution or data limitations affecting use.

Sources informing this workflow include [Data Carpentry's data organization guidance](https://datacarpentry.github.io/spreadsheet-ecology-lesson/02-common-mistakes.html) and [OpenAI's public notebook skill](https://github.com/openai/skills/blob/main/skills/.curated/jupyter-notebook/SKILL.md).
