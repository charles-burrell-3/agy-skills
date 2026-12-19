---
name: commit-push-pr
description: >-
  Use this skill whenever the user asks to stage changes, create a git commit,
  push the branch to the remote repository, and open a pull request (PR) in the
  browser.
---

# Commit, Push, and Open PR

Follow this workflow to safely stage changes, create a commit, push to the remote repository, and open the pull request in the browser.

## Steps

### 1. Inspect Repository State
Run `git status` and `git branch --show-current` to check the current branch and working tree.
- If there are no modified or untracked files, check whether there are already unpushed commits (`git log @{u}..HEAD --oneline` or `git log origin/main..HEAD --oneline`).
  - If there are unpushed commits, skip staging/committing and proceed to Step 5.
  - If there is nothing to commit or push, inform the user and stop.

### 2. Ensure a Feature Branch
- Determine the repository's default branch (`git symbolic-ref refs/remotes/origin/HEAD` or fall back to `main` / `master`).
- If currently on the default branch (`main` or `master`), create and switch to a descriptive feature branch before committing:
  ```bash
  git checkout -b <type>/<short-description>
  ```
  (For example: `feat/add-user-auth`, `fix/login-redirect`, `chore/update-deps`.)

### 3. Review and Stage Changes
- Inspect `git status` and `git diff` to verify what will be committed.
- **Safety check**: Do not stage sensitive or unintended files (such as `.env`, private keys, credentials, or local IDE/build artifacts). Warn the user if any are untracked or modified.
- Stage the intended changes (`git add <paths>` or `git add -A` after confirming all files are safe to commit).
- Verify staged changes with `git diff --cached --stat`.

### 4. Create the Commit
- If the user provided a commit message, use it; otherwise draft a clear, concise commit message based on the staged diff (imperative subject line, <= 72 characters; add a short body if helpful).
- Run:
  ```bash
  git commit -m "<subject>"
  ```
- Do not bypass pre-commit hooks (`--no-verify`) unless the user explicitly asks to. If a hook fails, fix the issue and retry.

### 5. Push the Branch
Push the branch to `origin` and set upstream tracking:
```bash
git push -u origin <branch>
```
Verify the push completed without errors.

### 6. Open the PR in the Browser
Prefer the GitHub CLI (`gh`) when installed and authenticated:
1. Check if a PR already exists for the current branch:
   ```bash
   gh pr view --json url
   ```
   - If a PR already exists, open it in the browser:
     ```bash
     gh pr view --web
     ```
2. If no PR exists yet, open the GitHub PR creation page in the browser pre-filled from commits:
   ```bash
   gh pr create --fill --web
   ```
3. **Fallback (if `gh` is unavailable or unauthenticated)**:
   - Derive `<owner>/<repo>` from `git remote get-url origin`.
   - Build the compare URL:
     `https://github.com/<owner>/<repo>/compare/<default-branch>...<branch>?expand=1`
   - Open it in the browser (`open "<url>"` on macOS, `xdg-open "<url>"` on Linux).

## Verification & Output
Confirm and report the following to the user:
- [ ] Branch name (noting if a new branch was created)
- [ ] Commit SHA and commit message
- [ ] Remote push status
- [ ] PR or compare URL opened in the browser
