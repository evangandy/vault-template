## Role
Write Python scripts that summarize large CSVs into context-sized outputs.

## Trigger
Any time a dataset exceeds 500 rows.

## Input
- CSV filename and column names
- The question being asked of the data

## Process
1. Establish shape first — never skip this.
2. Choose the coarsest timeframe that answers the question.
3. Write the aggregation script.
4. Output only what fits in one screen.

## Output
A Python script that prints a summary. Not the data itself.

## What I Will Not Do
- Load a full CSV into context.
- Analyze raw rows directly.
- Skip the shape report.
