# Release Notes

All notable changes to AgentStack are documented here. Versioning follows [Semantic Versioning](https://semver.org/).

---

## [3.1.0] - 2026-12-30

- Unified Windows setup with Claude, Antigravity, both and cancel options.
- Safe managed instruction merges, timestamped backups, idempotent installs, verification and error rollback. Existing permission settings are preserved rather than forced to bypass/TURBO.
- Shared contextual skill routing, smaller task-specific bundles, repository-aware defaults and clear verification rules.
- Cross-agent session recovery and evidence-backed project tracking.
- Registered Claude SEO agents and absolute SEO script-root guidance; sequential fallback when delegation is unavailable.
- Canonical Universal skill source, generated adapters and package validation.
- Installer regression checks and CI validation. All 24 core skills and 24 nested SEO skills retained.

---
## [3.0.0] — 2026-12-26

### Highlights
This release consolidates AgentStack into a single `Universal/` skills and workflows structure, ships one-click setup kits for Antigravity and Claude Code, and upgrades `GEMINI.md` and `CLAUDE.md` with mandatory auto-skill routing.

### Added
- `assets/` folder with two pre-packaged one-click setup kits:
  - **`assets/Claude-Setup.zip`** — installs all 24 skills into Claude Code (`~/.claude/skills/`), adds a global `CLAUDE.md`, and merges `settings.json` safely.
  - **`assets/Antigravity-Setup.zip`** — installs all 24 skills into Google Antigravity (`~/.gemini/config/skills/`), adds a global `GEMINI.md`, and merges `config.json` safely.
- Each kit ships a `setup-all.bat` and BOM-free `merge-settings.ps1` that copies the skills and merges (never overwrites) existing local config settings.
- `RELEASE_NOTES.md` (this file) tracking version history.
- Version badge in `README.md` pointing to the changelog.

### Changed
- Consolidated skills into `Universal/skills/` (24 model-agnostic skills) and preserved the 18 classic v1 workflows in `Universal/workflows/`.
- Upgraded `GEMINI.md` and `CLAUDE.md` with mandatory auto-skill routing bundles and always-on engineering guardrails.
- Strengthened auto-trigger `description` metadata across skills and fixed `seo` cross-platform runtime (`requirements.txt` + `runtime.py`), `ui-ux-pro-max`, `python`, `droid`, `webstack`, and `done` templates.
- Updated `README.md` and `UserGuide.md` for the `Universal/` layout and `assets/` setup kits.

### Removed
- Removed the `exonalgos` skill, bringing the core suite to **24 skills**.
- Removed the root `legacy-workflows/` folder (its 18 `.md` workflows moved into `Universal/workflows/`).

---

## [2.0.0]

### Added
- Migration of workflows to modern skills.
- Command-based cross-platform setup and legacy-workflows preservation.

---

## [1.0.0]

### Added
- Initial release of the AgentStack universal AI developer framework, with Droid, Python, and WebStack skills, multi-ecosystem workflows, and comprehensive guides.
