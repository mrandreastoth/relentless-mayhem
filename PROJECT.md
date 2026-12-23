# RELENTLESS MAYHEM!!! — project context

## Identity and direction

RELENTLESS MAYHEM!!! is an original browser-based vertical scrolling shoot 'em up under the RELENTLESS brand, with the energy and spirit of classic Amiga arcade shooters (not a recreation of a particular title). The creator directs the design; the game should feel dramatic, fast and responsive, with an epic presentation, distinctive artwork, energetic chiptune-style gameplay music and satisfying sound effects. Mobile playability matters, alongside keyboard and mouse controls.

Community Edition baseline at handover: **v140, 22 December 2026**. The official title is uppercase with three exclamation marks. Credits: APT · Andreas Peter Toth (Creator · Game design & direction), ChatGPT (AI collaborator · Development & creative production) and Codex (AI collaborator · Software engineering & testing). The copyright notice reads “Copyright © 2026 Andreas Toth”. Preserve the current title artwork and typography.

APT is Andreas Toth’s creative brand and intended future company name. RELENTLESS is the game franchise brand. Keep the combined creator credit on the title screen and in the information panel. Use Andreas Toth when naming the creator separately, including in social previews.

## Architecture and source files

- `index.html` is the lightweight Pages entry point. It supplies Open Graph metadata and displays `game.html` in a full-page iframe so link previews can read the metadata without downloading embedded artwork.
- `game.html` is the authoritative full-resolution, self-contained game. HTML/CSS provide overlays, title/intro and toolbar UI; JavaScript manages canvas gameplay, states, input, animation/timing and synthesised audio. Artwork is largely embedded.
- `compact.html`: compact self-contained preview of the same version; historically optimised for the in-chat size budget. Do not treat this reduced copy as the artwork source or regress the full build.
- The original upper-sky artwork is embedded in `game.html` (Git blob SHA-1 `86ff527b0786127d5304b0a678ba65e9f3118733`). Both builds load their own embedded artwork.
- `cover.jpg` is the approved 1280 × 672 social preview captured from the full build (now `game.html`) with the sky illuminated during logo replay. The widescreen framing, hidden Play button and stationary logo and credits apply only to the capture.
- `.nojekyll`: intentional empty marker for static Pages publishing.
- `README.md`: public introduction, playing and licensing information. `CHANGELOG.md`: detailed recent v139 development notes. `ASSETS.md`: separate rights notice. `LICENSE`: standard GPLv3 text.

Use `./serve-lan.sh` to serve the project over the local network for desktop and phone testing. The script uses Python 3 and binds to all network interfaces. Keep it running only while testing and stop it with Ctrl+C.

The existing code is the definitive reference for exact mechanics and numerical values. Prefer inspecting it before changing a behaviour. The following is durable design intent and a regression checklist, not a claim that every historical request is currently flawless.

## Title and intro

- The launch screen includes an **Effects quality** control, defaulting to High. High must preserve the current presentation exactly. Medium groups title movement, reduces screen shake and explosion particles. Low removes screen shake and further reduces explosion particles. Gameplay rules remain identical. The **Launch RELENTLESS MAYHEM!!!** button unlocks audio and starts the complete title presentation. Separate logo elements (RELENTLESS, MAYHEM, and the three exclamation marks) enter in sequence, with impact flash, mechanical shake, glow and motion; animate the Play/launch control coherently with the title. Preserve the effects and established timing.
- The rocket/ship, logo and launch control should remain aligned and centred as intended. Maintain the title scene, animated ship/exhaust, sky lighting and subtle dynamic effects. Hover/press interactions are intentional, not generic browser styling.
- The title animation and toolbar must share the intro timeline. Debug scrubbing should affect all intro-animated objects, including the toolbar. No animated objects should vanish behind or be clipped at the border between the original artwork and the additional background region; the debug bar must not be obscured by moving UI.
- Preserve the original background art. The new upper sky is genuine additional artwork, not a mirror; apply the gradient only to that extension. The shared boot/background colour is sampled from the original upper edge (v139 notes: #021818). Do not alter the original image simply to fill a new area.
- An ordinary title restart/return is different from a full reboot. On title return, show the version in the toolbar and avoid exposing gameplay-only controls or overlays inappropriately.

## Controls, gameplay and audio

- Keyboard: arrow keys or WASD to move, Space to fire. Mouse/touch movement also supported; keep mobile controls usable. The in-game information panel is the live reference for shortcuts and mechanics.
- Fire mode is tri-state (F or crosshair control): manual, fire while moving (default), auto-fire. Preserve the distinct inactive/half-red/full-red visual indicators and matching tooltip. Do not accidentally fire manual mode just by moving.
- Nuke control (X or mushroom-cloud button): default stock 3, cap 5; stock refills on return to title (including demo exit) or initiation of restart/Try again, not again on starting a new run. Button disabled out of playable state. It has a brief white activation flash; preserve stock fill indicators and gameplay effect.
- Sound normally enabled with the browser's required activation gesture. Master mute and music stepping are independent. Music begins at 100%; T cycles 100 → 75 → 50 → 25 → 0 → 25 → 50 → 75 → 100% and reverses at endpoints. Muting makes music indicator silver-grey, does not alter its stored volume or direction, and still allows adjustment. Only selected music volume zero uses the crossed-out note. Reboot restores music defaults.
- Strong original synth/game sound: epic title, energetic retro gameplay, rocket roar, bass-heavy explosions, laser effects and an industrial metallic slam at death. No copied music or artwork.
- Game over: large skull stamps/slams from the front with a deep metallic impact and screen shake; glowing/pulsing eyes, evil laugh and associated shake. Preserve the normal game-over sequence, delayed controls and visual/audio synchronisation.
- Restart and return-to-title transitions fade appropriately, rather than a pure-white stop. Preserve pause highlighting and distinct controls for stop/restart. Suppress unwanted focus outlines inside the game while retaining explicit interaction and state feedback.

## Attract mode and debug state

The following v139 behaviour is documented in `CHANGELOG.md`; regressions here have been particularly important.

- Attract mode starts after 25 seconds of title inactivity and runs AI gameplay for up to 45 seconds. Space, Enter, Esc, Q, click/tap on the game area or Stop exit a demo to the title; a separate action starts a real run. Do not convert an exit event into a player launch or shot.
- Pointer movement alone does not reset the countdown. Open guide and unfinished scrubbing suspend automatic launch. Merely showing the debug bar does not.
- G toggles debug bar, including during gameplay. Intro scrubbing is appropriate only during intro/title and is disabled during gameplay. Full reboot disposes the complete previous session (controls, handlers, timers, audio, animations, gameplay state), hides debug UI for fresh launch and restores defaults.
- K/Skull: self-destruct from player gameplay even when paused, including when debug bar is hidden; bypass invulnerability and run normal death flow. Disabled during demos, title and other non-player states.
- Title/demo countdown has manually actionable DEMO STARTS / DEMO ENDS plus H hold/resume. Hold suspends automatic countdown, **not** title animation or AI gameplay; independent of debug bar visibility and survives demo start/stop and return from player run. Held demo death may remain at the death screen until manual end or resume.
- Player gameplay timer displays PLAYING and elapsed gameplay; read-only. H is now overlay-free debug pause (distinct from ordinary pause), unavailable during entry, ordinary pause or death. Time freezes during either pause/death. X/nuke during debug pause resumes before firing; ordinary pause, entry, death and empty stock still block it. New player runs start unpaused, independent of title countdown hold. Reboot resets both hold and debug pause.

## Licensing and ownership

The Community Edition functional game code is GPL-3.0-only. Separate artwork, music/audio content and RELENTLESS names, logos and branding are reserved as described in `ASSETS.md`, to the extent rights are held; do not invent rights, legal promises or licensing exceptions. The creator may separately license code for which they hold the necessary rights, including a possible future commercial edition. Do not accept contributions on an assumption of automatic commercial relicensing rights.

## Process history

Development through v139 used iterative ChatGPT conversations, numbered ZIP baselines, original image assets and regression checks. We're moving to GitHub/Codex so the repository and Git history can become durable project knowledge. The old working environment contained targeted scripts for attract mode, reboot, death, keyboard input, entry routing, music and debug pause; they were not part of the v139 distributable. Do not infer that the full earlier chat or its temporary files will be present in a new Codex session.
