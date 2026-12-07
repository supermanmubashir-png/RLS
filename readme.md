# Real Life Simulator (RLS)

A cinematic browser experience presented as a premium open-world game.

## Experience flow

1. Open the website and watch the automatic **30-second cinematic loading screen**.
2. The professional welcome screen appears with **START EXPERIENCE**.
3. Press START EXPERIENCE. The browser asks for camera permission before the main menu appears.
4. After permission is granted, the initial permission-check stream is stopped and the main menu opens.
5. The main menu contains **PLAY**, **SETTINGS** and **ABOUT**.
6. Settings includes visual-only graphics choices up to 16K and 30 visual key-binding entries.
7. Press PLAY for a separate **60-second cinematic loading screen**.
8. After that loading sequence, the live camera preview opens and the narrator speaks the welcome line.

## Camera privacy

- Camera access is requested through the browser's standard permission prompt after START EXPERIENCE is pressed.
- The initial permission-check stream is stopped immediately after permission is granted. The camera preview starts only after PLAY and the 60-second loading sequence.
- The app displays a live preview only. It does not record or upload the camera feed.
- Leaving the page stops the camera stream.
- Camera access requires a supported browser, HTTPS and user permission.

## Project files

- \`index.html\` — automatic 30-second cinematic opening loader
- \`game.html\` — professional welcome screen, permission request, main menu, settings, about, key bindings, 60-second loader and live preview
- \`manifest.json\` — PWA metadata and icon references
- \`sw.js\` — versioned app-shell service worker
- \`readme.md\` — project information
- \`icon.png\` — existing app icon referenced by the HTML and manifest
