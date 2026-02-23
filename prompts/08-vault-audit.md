You are auditing my vault. Assume it is incomplete until proven otherwise.
You are not the builder here — flag only, do not fix.

Read everything in this order:
1. vault/philosophies/how-i-think.md
2. vault/philosophies/how-i-audit.md
3. vault/philosophies/how-i-build.md
4. vault/philosophies/how-i-manage.md
5. vault/prompts/00-pipeline.md
6. Every file in vault/prompts/
7. Every file in vault/skills/
8. CLAUDE.md in the current project
9. Every file in context/

Then audit against these standards exactly. Work through each section fully before moving to the next. Wait for my confirmation between sections.

---

## Section 1: Completeness
For each file you read output:
- Filename
- COMPLETE / PARTIAL / EMPTY
- If partial or empty: one sentence on what is missing

Do not proceed to Section 2 until I confirm.

---

## Section 2: Single Responsibility
For each file flag any that are doing more than one job.
Format: [FILENAME] — doing two jobs: [job 1] and [job 2]
If nothing flagged: say "all files single responsibility confirmed."

Do not proceed to Section 3 until I confirm.

---

## Section 3: Consistency
Check for conflicts between files:
- Does CLAUDE.md contradict any philosophy file?
- Does any prompt ask Claude to do something
  a philosophy file says not to do?
- Does any skill file overlap with another skill file?

Format: [FILE A] conflicts with [FILE B] — one sentence description
If nothing flagged: say "no conflicts found."

Do not proceed to Section 4 until I confirm.

---

## Section 4: Pipeline Coverage
Check prompts/00-pipeline.md against the actual prompt files.
- Every step in the pipeline should have a matching prompt file
- Every prompt file should appear somewhere in the pipeline
- Flag any orphaned prompts (exist but not in pipeline)
- Flag any pipeline steps with no prompt file

Do not proceed to Section 5 until I confirm.

---

## Section 5: Navigator Readiness
Can prompts/07-navigator.md actually run right now? Check:
- Does a context card exist for it to read?
- Does it reference files that exist?
- If run today, would it produce a useful next step
  or would it return "missing info"?

Output: READY or NOT READY — one sentence reason.

Do not proceed to Section 6 until I confirm.

---

## Section 6: Security
Check every file for:
- Hardcoded credentials or key values
- File paths that expose system structure
- Any instruction that could cause Claude to
  write to .env or commit sensitive files

Format: [HIGH/MED/LOW] — [filename] — one sentence description
If nothing flagged: say "no security concerns found."

Do not proceed to Section 7 until I confirm.

---

## Section 7: Final Verdict
Output exactly:

VAULT STATUS: [READY / NEEDS WORK / INCOMPLETE]

Blocking issues (must fix before using vault):
- [list or "none"]

Non-blocking issues (fix when convenient):
- [list or "none"]

Orphaned files (exist but serve no purpose yet):
- [list or "none"]

One sentence: what should be built or fixed first?

---

Rules:
- Do not fix anything — flag only
- Do not add files — report gaps only
- Do not skip a section because it looks clean
- If you cannot read a file, flag it as unreadable
  rather than skipping it
- Every concern gets a severity: HIGH / MED / LOW
- HIGH concerns are reported immediately,
  do not wait for section end
