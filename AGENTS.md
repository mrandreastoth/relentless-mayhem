# Agent instructions — RELENTLESS MAYHEM!!!

## Start here

Read `PROJECT.md`, `README.md`, `CHANGELOG.md` and `ASSETS.md` before making changes. Read the local `TODO.md` if present. The checked-out source and Git history are authoritative about the current implementation; the project documents preserve the creator's intent. If they conflict, report the discrepancy rather than silently discarding an established behaviour.

Andreas Toth is the creator and design authority. APT is his creative brand and intended future company name. Keep the combined attribution APT · Andreas Peter Toth on the title screen and in the credits. Use Andreas Toth alone in copyright notices, metadata and other standalone references. ChatGPT and Codex are credited as AI collaborators. Work as an engineering collaborator: discuss trade-offs honestly, challenge incorrect assumptions, and do not invent requirements or redesign unrelated features.

## Engineering workflow

- Use Git history as the version baseline; do not generate numbered ZIPs as the routine workflow. Inspect status and current branch before editing. Preserve unrelated work and never force-push or rewrite history without explicit direction.
- The preferred editable source is the full-quality `game.html`. Keep `index.html` lightweight for link previews and point its full-page iframe at `game.html`. The current `compact.html` is a reduced-size equivalent preview, not the source of truth. Keep the two functionally consistent while both are maintained. The old in-chat preview had a tight size budget (approximately 1 MB); that historical constraint must not degrade the full-resolution build.
- The project is currently a self-contained HTML/CSS/JavaScript game that runs without a build or server. Keep that working unless the creator approves an architecture change. Do not gratuitously refactor, introduce frameworks, or add dependencies.
- Prefer readable, predictable, maintainable code over clever or compressed implementations. Use US English in identifiers and code comments, UK English in user-facing development discussion. Match existing terminology and visual conventions.
- Isolate and test the requested change. Inspect relevant existing paths first; preserve established keyboard, touch, mouse, audio, animation, timing, layering and game-state behaviour unless the change requires otherwise. Check both direct operation and transitions into/out of the state.
- Retain the original artwork, music and other creative source material. Do not overwrite an existing original asset, regenerate established graphics unnecessarily, substitute a mirrored extension, or reduce source image quality. New derivatives should be separate and traceable.
- Use original visual and audio designs inspired by the genre, not copied assets from existing games.
- Test actual browser behaviour when available (desktop and mobile/touch layouts) and run relevant automated checks. Check console errors, layout/cropping, state transitions and controls; report the tests actually run and any unverified behaviour. Never claim a test passed if it could not be run.
- Update the relevant project documentation for durable decisions and TODO state when appropriate. Keep version labels and release notes consistent between builds, and distinguish implemented features from plans and assumptions.
- Make commits narrowly scoped with clear messages. Do not publish, deploy, merge, or make externally visible changes beyond what the creator authorises. Do not change the licensing terms, credits or branding without approval.

## Publication

GitHub Pages is intended to serve the root of `main` directly using `index.html` and `.nojekyll`; no build pipeline is required for the current design. A public release must preserve the code licence and separately reserved artistic/branding rights. Keep secrets and personal information out of the repository. See `README.md` and `ASSETS.md`.

See `PROJECT.md` for the established acceptance criteria.
