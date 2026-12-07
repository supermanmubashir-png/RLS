# Real Life Simulator (RLS)

A cinematic browser-based experience presented as a premium open-world game.

## Experience flow
1. Open the app and press **START EXPERIENCE**.
2. Watch the 60-second cinematic loading sequence.
3. The main menu appears with Play, Settings and About.
4. Settings includes ultra graphics presets, resolutions up to 16K and 30 visual key-binding rows.
5. Press **Play** to enter the live camera experience. The browser requests camera permission.
6. After permission is granted, the screen displays the live camera preview and the narrator speaks the welcome line.

## Camera privacy
- Camera access uses the browser's standard permission prompt.
- The camera is used only for a live preview; the app does not upload or record the feed.
- Leaving the page stops the camera stream.

## Browser requirements
Camera access requires HTTPS (such as GitHub Pages), a supported browser and user permission. Fullscreen and spoken narration depend on browser/device support.

## Project files
- index.html — cinematic loading screen with animated background
- game.html — main menu, settings, about, key-bindings and camera experience
- manifest.json — PWA metadata and icon references
- sw.js — app-shell service worker
- readme.md — project information
- icon.png — app icon (referenced by the HTML and manifest)
