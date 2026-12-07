# Real Life Simulator (RLS)

A cinematic browser experience presented as a premium open-world game.

## Experience flow

1. Open the website and watch the automatic **30-second cinematic loading screen**.
2. The professional welcome screen appears with **START EXPERIENCE**.
3. Press START EXPERIENCE. The browser asks for camera permission before the main menu appears.
4. After permission is granted, the initial permission-check stream is stopped and the main menu opens.
5. The main menu contains **PLAY**, **SETTINGS** and **ABOUT**.
6. Settings includes expanded visual-only graphics, display, world simulation and gameplay choices, plus 30 visual key-binding entries.
7. Audio settings provide working master, UI sound effects, menu ambience and narrator volume controls, plus a mute toggle and test sound.
8. Press PLAY for a separate **60-second cinematic loading screen**.
9. After that loading sequence, the live camera preview opens and the narrator speaks the welcome line.
10. If the camera cannot start, RLS displays a cinematic still image with a clear camera-unavailable message and retry button.

## Sound

- Interface hover, click, selection and confirmation sounds are generated locally with the Web Audio API.
- A quiet synthesized ambient tone plays in the menu.
- Audio controls are available in Settings. Browser audio support and user interaction are required.

## Camera privacy

- Camera access is requested through the browser's standard permission prompt after START EXPERIENCE is pressed.
- The initial permission-check stream is stopped immediately after permission is granted. The camera preview starts only after PLAY and the 60-second loading sequence.
- The app displays a live preview only. It does not record or upload the camera feed.
- When camera preview fails, the fallback is a still image and is labelled as such; it is not presented as live video.
- Leaving the page stops the camera stream.
- Camera access requires a supported browser, HTTPS and user permission.

## Settings behaviour

- Resolution, graphics, display, world and gameplay options are visual-only and do not change actual device rendering.
- The 30 key-binding entries are visual-only and do not change physical keyboard controls.
- Audio sliders, mute and generated interface sounds affect actual audio output.

## Project files

- `index.html` — automatic 30-second cinematic opening loader
- `game.html` — welcome screen, camera permission request, main menu, expanded settings, audio effects, 60-second loader, camera preview and still-image fallback
- `manifest.json` — PWA metadata and icon references
- `sw.js` — versioned app-shell service worker
- `readme.md` — project information
- `icon.png` — existing app icon referenced by the HTML and manifest
