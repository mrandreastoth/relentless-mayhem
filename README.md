# RELENTLESS MAYHEM!!!

**Community Edition · v140**

A browser-based vertical shoot ’em up by **APT · Andreas Peter Toth**, developed in collaboration with ChatGPT and Codex.

## Play

[Play online](https://mrandreastoth.github.io/relentless-mayhem/) or open [index.html](index.html) locally in a modern browser. It loads `game.html` inside the same Pages-style wrapper.

Click **Launch RELENTLESS MAYHEM!!!** to enable the game and its audio. The toolbar's information button opens the full controls, gameplay, debug guide, credits and licensing information. The launch screen offers **Effects quality** with High, Medium and Low settings. High preserves the v139 presentation; Medium and Low reduce animation and explosion effects for mobile performance. This is an initial optimisation: Low still needs further tuning for phones during scenes with many simultaneous explosions.

- `index.html` is the lightweight GitHub Pages entry point. Keep it alongside `game.html` when copying the website.
- `game.html` contains the full-resolution, self-contained game.
- `compact.html`: smaller, self-contained preview build of the same version; original artwork is preserved in the full-resolution build.

No server or build step is required to play either HTML version directly. For phone testing on the same Wi-Fi network, the included `serve-lan.sh` support script starts a local server bound to the network interfaces and prints the address to open on the phone. Run `./serve-lan.sh` from the project folder (Python 3 is required), keep its terminal open while testing, and stop it with Ctrl+C. A firewall may need to allow the connection. For development, modify `game.html` and keep `compact.html` functionally consistent.

## Licensing

Copyright © 2026 Andreas Toth.

**Game code:** GNU General Public License, version 3 only (SPDX: `GPL-3.0-only`). See [LICENSE](LICENSE). You may use, modify and redistribute the game code under the terms of that licence. The software is provided without warranty.

**Non-code content:** Independent artwork, musical and other audio content, and RELENTLESS names, logos and branding are separately reserved. The GPL grant covers the functional game code, including its rendering and audio-generation implementation, not separate artistic works merely included with or embedded in it. See [ASSETS.md](ASSETS.md) for the scope of the non-code rights notice. This is not a restriction on the rights granted by the GPL for the code itself.

For licensing enquiries, contact Andreas through [GitHub](https://github.com/mrandreastoth). The copyright holder reserves the ability to license code for which they hold the necessary rights under additional terms, including a future commercial edition.

## Contributions

Feedback and issue reports are welcome. Before accepting third-party code or assets for incorporation into a future commercial edition, the project owner must agree appropriate contribution and relicensing terms with the contributor. This README is not a contributor licence agreement and does not itself assign any contributor's rights.

## Version history

See [CHANGELOG.md](CHANGELOG.md) for the development notes.
