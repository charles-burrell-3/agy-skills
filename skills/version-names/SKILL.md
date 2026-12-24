---
name: version-names
description: >-
  Use this skill whenever preparing a release, bumping a version, or tagging a
  project using a version names file. Reads the next unused version name from a
  specified file, marks it as used in that file, ignores `#`-prefixed content in
  the version name itself while including it as context in CHANGELOG.md, and
  updates README.md, CHANGELOG.md, and git tag push messages.
---

# Version Names Release Workflow

Follow this workflow to assign a release codename from a version names file, mark it as used, and propagate the version name across `README.md`, `CHANGELOG.md`, and git tag messages.

## Version Names File Format

Each non-empty line in the version names file (e.g., `version_names.txt`) follows one of these forms:

- **Available entry**: `<VersionName>` or `<VersionName> # <Context description>`
- **Used entry**: `[USED <version>] <VersionName> # <Context description>` (or `[USED] <VersionName> ...`)
- **Comment line**: `# ...` (starts with `#` after optional leading whitespace)

### Parsing Rules
1. **Skip** blank lines, full-line comments (lines starting with `#`), and already-used entries (lines starting with `[USED`).
2. **Extract the version name**: Take everything **before** the first `#` on the line and trim leading/trailing whitespace. All content starting from `#` onward MUST be excluded from the version name itself (including in `README.md`, `CHANGELOG.md` headings, and git tag messages).
3. **Extract changelog context**: If the line contains `#`, take everything **after** the first `#`, trim leading/trailing whitespace, and preserve it exclusively as context for `CHANGELOG.md`.

Example line:
```text
Anansi # West African trickster spider god associated with stories, wisdom, and cunning.
```
- **Version name**: `Anansi`
- **Changelog context**: `West African trickster spider god associated with stories, wisdom, and cunning.`

## Steps

### 1. Determine Inputs
Confirm or determine:
1. **Version names file path**: Use the file specified by the user. If none is specified, check for `version_names.txt` in the repository root; if not found, ask the user for the path.
2. **Release version (SemVer)**: Determine the target semantic version (e.g., `v1.0.0`) from the user's request, recent git tags (`git tag --sort=-v:refname`), or `CHANGELOG.md`. Ask the user if unclear.
3. **Selected version name**: Pick the **first unused entry** from the file (unless the user explicitly requested a specific unused name from the file). If no unused names remain, inform the user and stop.

### 2. Mark the Version Name as Used
Edit the version names file in place so the selected line is prefixed with `[USED <version>]` (or `[USED]` if no semantic version applies), preserving the original name and any `#` context intact:

```text
[USED v1.0.0] Anansi # West African trickster spider god associated with stories, wisdom, and cunning.
```

Verify that only the selected line was modified and no other entries were altered.

### 3. Update `README.md`
Update `README.md` with the release version and clean version name (**without** any `#` context):
- If `README.md` already has a version line, badge, or `## Version` section, update it in place (e.g., `v1.0.0 (Anansi)`).
- Otherwise, add a `## Version` subsection under `# Details` (or near the top if `# Details` is absent):
  ```markdown
  ## Version
  v1.0.0 (Anansi)
  ```

### 4. Update `CHANGELOG.md`
Update `CHANGELOG.md` (following [Keep a Changelog](https://keepachangelog.com/) format):
1. Add a new release heading using the semantic version, today's date (`YYYY-MM-DD`), and the clean version name (without `#` content):
   ```markdown
   ## [v1.0.0] - YYYY-MM-DD (Anansi)
   ```
2. If the entry had `#` context, place it directly beneath the release heading as context (e.g., as a blockquote):
   ```markdown
   > *Anansi — West African trickster spider god associated with stories, wisdom, and cunning.*
   ```
3. Move any relevant items from `## [Unreleased]` (or summarize the changes since the previous tag) into `Added`, `Changed`, `Fixed`, or `Removed` subsections under the new release heading, leaving an empty `## [Unreleased]` section above if one existed.

### 5. Commit Release Updates and Tag
1. Review all modified files (`git diff`) to confirm:
   - The version names file marks the chosen entry with `[USED <version>]`.
   - `README.md` displays the clean version and version name with no `#` content.
   - `CHANGELOG.md` includes the clean version name in the heading and the `#` content as context beneath it.
2. Stage and commit the release changes (or follow the repository's commit/branch workflow):
   ```bash
   git add <version-names-file> README.md CHANGELOG.md
   git commit -m "Release v1.0.0 (Anansi)"
   ```
3. Create an **annotated** git tag whose message includes the version and clean version name (no `#` content):
   ```bash
   git tag -a v1.0.0 -m "Release v1.0.0 (Anansi)"
   ```
4. Push the commit and tag to the remote (only when the user asks to push/publish, or as part of a release push):
   ```bash
   git push origin HEAD
   git push origin v1.0.0
   ```

## Verification Checklist
Before finishing, confirm and report to the user:
- [ ] Version names file path and the entry marked `[USED <version>]`
- [ ] Clean version name used (confirming `#` content was excluded from the name itself)
- [ ] `README.md` updated with the version and clean version name
- [ ] `CHANGELOG.md` updated with the release heading, `#` context, and release notes
- [ ] Annotated git tag created (and pushed, if requested) with the version and clean version name in the tag message
