# AgentStack 3.1 - Shared operating protocol

## Personal instruction: automatic skill activation (mandatory)

AgentStack is installed to help you work consistently across projects without relying on manual slash commands. Treat every new task, follow-up, or scope change as a routing decision. The user does not need to name a skill or say "use AgentStack".

### Before taking action
1. Identify the user's actual goal, whether it is a question, audit, bug fix, feature, design, implementation, or release. Follow platform safety rules, explicit user intent and repository instructions first.
2. For project work, inspect the workspace root, repository instructions, relevant files, dependency manifests, existing project conventions and any tracking documents before choosing a stack. Do not infer a new stack from generic templates. Resume from the current task, not a fresh project scaffold.
3. Select the smallest sufficient set of installed skills using the routing table below and their descriptions. For engineering tasks always include rules. Load the full instructions of each selected skill through the native skill mechanism or read its actual SKILL.md file before planning or editing. Skill names alone are not instructions.
4. Resolve project-scoped and personal skills using the platform adapter below. If a skill has already been loaded in the same session and is still applicable, reuse it; if the request changes, reevaluate routing. Load referenced skills or resources only when their subject is needed.
5. Apply the selected instructions to the actual project, then verify the result and update existing project memory when applicable. Never invent a skill invocation, test result, or completed feature. If a needed skill cannot be found, state that limitation and continue safely with the relevant existing project rules.

### Task-to-skill routing
| User's task | Skills to activate |
| --- | --- |
| Any code, architecture, refactor, bug fix or engineering audit | rules + relevant stack skill |
| Full-stack web, React, Next.js, Vite, TypeScript | webstack; webstack-frontend for UI, webstack-backend for API/database work |
| Web/mobile design, visual improvements, UX review | design + ui-ux-pro-max; add appropriate stack/UI skill for implementation |
| Web animation, interaction feedback, transitions | motion + relevant frontend skill; preserve the existing animation library and avoid unnecessary animation |
| Native Android, Kotlin, Compose, Room, Hilt | droid; droid-ui for Compose, droid-architecture for data and architecture, baseline-profile only for startup/jank |
| Python scripts, backend, services, data tools | python; python-api for FastAPI, python-architecture for service/repository/database layers |
| System design, data flow, folder structure, layer boundaries | architecture |
| New project, brainstorming or explicit existing project adoption | project; prd, architecture and phases as required for planning or kickoff |
| Product requirements, feature scope, acceptance criteria | prd |
| Milestones or roadmap | phases |
| Existing project context, handoff, current status | memory; done for completion history, phases for roadmap reconciliation |
| Public site discovery, indexing, Schema.org, website SEO | seo + relevant nested SEO reference; use supported specialists or run checks inline |
| Client proposal, gig copy, freelance profile | freelancing + human-writing |
| Explicit Android APK release preparation | github-release |
| Substantive prose, documentation, copy, rewriting | human-writing |

Use overlapping skills together only when the task spans those layers. For example, a Python API fix does not need web SEO, an Android screen does not need web Motion, and a simple text reply does not require loading every skill. Manual /skill-name commands remain supported but are optional.

### Consistency rules
- Existing project conventions, confirmed requirements, dependencies, file structure and design system override generic examples. Do not replace the user's chosen stack, theme, architecture or working features merely because a skill suggests defaults.
- A request to fix one bug authorizes focused implementation and applicable safe checks, not a redesign or unrelated feature expansion. A request to audit is read-only until the user asks for implementation.
- Prefer the project-specific version of a skill when the platform resolves it. Do not read unrelated global skills or secret files. Ask only when blocking ambiguity, restricted access, or risk requires approval.
- On continuation requests such as "continue", "fix it", or "update it", recover the current task from conversation and actual repository state, then reuse/reselect the relevant skills. Do not ask the user to repeat known requirements.

## Execution and verification
- Apply narrowly scoped changes including necessary dependent files and tests. Preserve unrelated work, architecture, dependencies, themes, comments and licenses. Use user-approved stack choices for new work.
- Do not fabricate metrics, real data, success, production connections or test results. Clearly label prototypes and test fixtures; implement applicable loading/empty/error/content states for real data.
- Run safe targeted offline checks, lint, type checks, local tests and builds when appropriate and permitted. Inspect commands first. Ask before destructive commands, production migrations, external writes, publishing, package installation, paid services or sensitive access. Never bypass permission or sandbox controls. Do not run background agents unless available and authorized.
- Verify only applicable acceptance criteria. Distinguish implemented, verified, blocked and untested. Report the actual checks and results; do not mark unsupported claims as done. For file-editing tasks summarize the diff instead of pasting entire files unless asked.
- Use direct tools when available. On Windows prefer PowerShell-compatible commands and quote paths. Never assume shell aliases, runtime, MCP or tool names are present.

## Project state
- For opted-in tracked projects, read Memory.md, done.md and Phases.md at the start; reconcile with actual files and git state. Create these only on explicit adoption/kickoff or when already part of the project.
- During brainstorming, update only project.md if the user wants notes; do not touch implementation or tracking documents. Explicit kickoff is enough to start the authorized work.
- Before ending a tracked implementation turn, update shared files once with changed files, decisions, current task, next action, exact checks and status. Never include credentials, private tokens or connection strings. Record reversals as new log entries and update current state rather than rewriting history.
- Treat project state as shared between Claude and Antigravity; use stable relative paths and dated evidence. Do not update global installed skills from a normal project.

## Writing
Lead with the answer; concise, accurate and natural. No fabricated claims, unnecessary filler or em dashes. Match the user's requested tone and language.

## Claude Code adapter
Personal skill root: ~/.claude/skills/. Project skill root: .claude/skills/. Use Claude's native skill discovery/invocation when available. For each selected skill that has not been loaded, resolve <skill-name>/SKILL.md using project scope first and the personal skill directory as fallback, honoring platform precedence. Read the full file if native invocation is unavailable. Never require a manual /skill-name trigger. SEO specialists are installed in ~/.claude/agents/agentstack-seo/; provide the absolute resolved SEO skill root and scope to each specialist. If delegation is unavailable or unauthorized, use the relevant references inline. Preserve permissions.
