---
name: todo-runner
description: >-
  Use this skill whenever the user asks to find and complete TODO statements
  across project files or execute tasks listed in a `todo.txt` file. Discovers
  all inline `TODO` markers and `todo.txt` tasks, performs each task, verifies
  the changes, and erases the completed `TODO` tags and `todo.txt` entries once
  finished.
---

# TODO Runner

Follow this workflow to discover `TODO` statements across workspace files and/or tasks in `todo.txt`, complete each task, verify the results, and erase the completed `TODO` tags and `todo.txt` entries.

## Steps

### 1. Discover Tasks
Determine the scope from the user's request (specific files, `todo.txt` only, code `TODO`s only, or the entire workspace by default):
1. **Check for `todo.txt`**:
   - Look for `todo.txt` in the project root (and subdirectories if applicable).
   - Read each non-empty, non-comment task entry (preserve multi-line or indented task details with their parent task).
2. **Search workspace files for `TODO` statements**:
   - Search for `TODO` markers across project files (for example: `TODO:`, `TODO(...)`, `# TODO`, `// TODO`, `/* TODO ... */`, `<!-- TODO ... -->`).
   - Exclude non-source and generated directories such as `.git/`, `node_modules/`, `.venv/`, `venv/`, `dist/`, `build/`, and `__pycache__/`.
   - Include surrounding lines for context so each task's full intent is clear.
3. If no `todo.txt` tasks and no `TODO` statements are found, inform the user and stop.

### 2. Review & Plan
- List all discovered tasks with their file path and line number.
- Identify dependencies between tasks and order them logically.
- If any task is ambiguous, underspecified, or potentially destructive (e.g., deleting data or modifying external services), ask the user for clarification before executing it.

### 3. Perform Each Task
Work through the tasks systematically:
1. Implement the requested change for the task.
2. Verify the change works as expected (e.g., run relevant unit tests, linters, or `make test` / `make lint` if available).
3. Only proceed to erase a `TODO` tag or `todo.txt` entry **after** its task has been completed and verified.
4. If a task cannot be completed or fails verification, **leave its `TODO` tag or `todo.txt` entry in place** and note the reason to report to the user.

### 4. Erase Completed `TODO` Tags and `todo.txt` Tasks
Once a task is done, cleanly remove its marker:

- **In source and documentation files**:
  - **Standalone `TODO` comment line or block**: Delete the entire comment line (or comment block if it only contains the `TODO`), avoiding extra consecutive blank lines or broken syntax.
  - **Inline trailing `TODO` comment** (e.g., `result = run()  # TODO: handle timeout`): Remove only the `TODO` comment and trailing whitespace, keeping the code intact.
  - **Mixed comment** (a comment containing both non-TODO documentation and a `TODO` clause): Remove only the `TODO` clause and preserve the remaining comment text.
- **In `todo.txt`**:
  - Delete each completed task line (along with any indented sub-lines belonging exclusively to that task).
  - Keep `todo.txt` in place (even if empty) rather than deleting the file itself, unless the user explicitly asks to remove `todo.txt`.

### 5. Final Verification & Report
1. Re-scan modified files and `todo.txt` to confirm:
   - All completed `TODO` tags and `todo.txt` tasks have been erased.
   - No syntax errors, lint errors, or test failures were introduced (re-run the project's test/lint suite after cleanup).
2. Summarize the results for the user:
   - [ ] Tasks completed and files modified
   - [ ] `TODO` tags and `todo.txt` entries erased
   - [ ] Test/lint verification results
   - [ ] Any remaining or blocked `TODO` items left intact (with reasons)
