# Changelog

## v140 — 22 December 2026

RELENTLESS MAYHEM!!! Community Edition

### Effects quality and mobile performance

- Added High, Medium and Low Effects quality settings on the launch screen. High preserves the v139 presentation. Medium groups title movement and reduces shake and explosion particles. Low removes shake, further reduces explosion particles and disables travelling shimmers across the toolbar and title Play button.
- The information panel reports Effects quality first, followed by the current fire mode, master sound state and music volume. It shows Hold mode only while the debug hold is active.
- The quality control is an initial mobile optimisation. Low still needs further tuning for phones during scenes with many simultaneous explosions.

### Controls and feedback

- Made the information panel's keyboard controls tappable, including press-and-hold movement and fire. Space starts a run from the title screen and resumes from the ordinary pause screen. G, H and K remain available from the panel.
- Added visible button hints on hover and keyboard focus, with long-press hints on touch. Hints cover the toolbar, debug controls and action buttons, and remain available after reboot.
- Applied consistent hover feedback to coloured toolbar buttons, changed the music volume indicator to muted teal, adjusted the Play glyph alignment and centred the debug pause icon.

### Title, pause and game flow

- Enabled the title-screen nuke button to replay the logo explosion without using a nuke charge. N now triggers the same title explosion; X remains the gameplay nuke shortcut.
- Kept the browser scroll position steady during title explosion replays.
- Made H independently toggleable during ordinary pause and game-over screens. Play dismisses the ordinary pause overlay while preserving H's held state; Restart and Stop carry the selected H state forward.
- H-held game and demo entries play their complete intro before pausing. The demo timer respects H, the demo prompt says “TITLE SCREEN”, and its Stop button sits beneath the text.
- Self-destruct preserves H and completes the full death sequence. The pause and game-over Stop buttons share the same background as their companion actions.

### Local phone testing

- Added `serve-lan.sh` to serve the game over the local network for desktop and phone testing without publishing to Pages.


## v139 — 22 December 2026

RELENTLESS MAYHEM!!! Community Edition

### Builds and artwork

- Open `game.html` in your browser. The game assets are embedded.
- `game.html` preserves the original-quality artwork. `compact.html` is the smaller preview build.
- The exact in-chat game source is between the GAME SOURCE START and GAME SOURCE END comments in `compact.html`. `game.html` is the preferred source.
- The lightweight `index.html` entry point retains the public URL and social preview metadata and loads the full game in an iframe.
- The shared background colour `#021818` comes from the darkest pixel in the top scanline.
- The upper sky uses new artwork. The alpha gradient is applied only to the new upper strip. Original title scene and all full-resolution assets are unchanged.

### Title and attract mode

- The title screen toolbar displays the current version on the left, including when returning from gameplay or demo.
- After 25 seconds of title inactivity, the AI plays for up to 45 seconds. Space, Enter, Esc, Q, click/tap on the game area, or Stop all return to the title. Starting a real run requires a separate action. The info panel and unfinished scrubbing suspend auto-launch. The debug bar itself does not.
- The debug countdown now has two adjacent controls. DEMO STARTS manually starts the demo, DEMO ENDS manually stops it. The pause/resume button (H) holds only the automatic countdown, leaving the title animation and AI gameplay active. H works independently of debug bar visibility. The held setting survives demo start/stop and return from a player-controlled run. A held demo can complete its death sequence without automatically leaving the game-over screen. Resume the countdown or manually end the demo to return to the title.

### Debug controls and reboot

- `G` toggles the debug bar, including during gameplay when the intro scrubber is disabled. The bar includes Reboot game, Self-destruct (K), the demo countdown and an intro scrubber with its own time display.
- `K` triggers self-destruct whether the debug bar is shown or hidden (including paused gameplay). It uses the normal game-over sequence, bypassing invulnerability. It is disabled outside player gameplay. The in-game guide now has a dedicated Debug Bar section.
- Reboot now disposes the complete old game session and starts a fresh one, including controls, timers, audio, animation and gameplay. The background colour sample is reused. Moving the pointer alone does not reset the demo countdown. Self-destruct is unavailable during demos.
- During player-controlled gameplay the timer displays PLAYING and elapsed gameplay time, and is read-only. The adjacent pause/resume control (H) toggles overlay-free debug pause without changing the main pause button. It is unavailable during entry, normal pause or death. The time freezes during either pause or death. The nuke button and X remain available during debug pause. They resume gameplay before firing. Normal pause, entry, death and empty inventory still prevent firing. A new player run starts unpaused even if demo countdown hold is enabled. Reboot resets both hold and debug pause.

### Music and sound

- The game-over slam uses an original industrial sound with broadband metallic resonance.
- Music starts at 100%. Each press of `T` changes the volume by 25 percentage points, stepping down to zero and then back up to 100%. Reboot restores 100% and downward direction.
- Music fill and note become silver-grey while master sound is muted. The music level and stepping direction are preserved and remain adjustable. The tooltip also reports Master muted. Only a selected music volume of zero uses the crossed-out note.

### Nukes

- Nuke stock is restored to the default three on returning to the title (including demo exit) or beginning a restart / Try again transition. The start of a new run does not refill it again. The nuke remains disabled until gameplay.

### Interface, credits and licensing

- Focus outlines are suppressed throughout the game, including keyboard-induced highlighting after interacting with controls. Explicit hover and game-state visual effects remain intact.
- The **Launch RELENTLESS MAYHEM!!!** button starts the title sequence and enables audio. The title stays hidden while the opening screen loads to prevent a brief flash.
- The info panel credits APT · Andreas Peter Toth (Creator · Game design & direction), ChatGPT (AI collaborator · Development & creative production) and Codex (AI collaborator · Software engineering & testing).
- The info panel now includes Licensing. The functional game code is GPL-3.0-only. Independent artwork, audio content and RELENTLESS branding are separately reserved. See [LICENSE](LICENSE) and [ASSETS.md](ASSETS.md).
