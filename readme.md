# Real Life Simulator (RLS)

Real Life Simulator is a minimal browser-based experience built around one idea: your real surroundings are the game world.

## Experience

1. Open the app's index page.
2. Tap **Tap to enter** to begin the cinematic loading sequence.
3. The loading sequence runs for 60 seconds.
4. RLS opens game.html and requests permission to use the device camera.
5. After permission is granted, the screen shows only the live camera preview.
6. The narrator says: "Welcome to Real Life Simulator. Enjoy full customization and real graphics."

## Camera privacy

- Camera access uses the browser's standard permission prompt.
- The camera is used only to display a live preview.
- There are no photo or video capture controls.
- The camera feed is not uploaded or recorded by this app.
- Leaving the page stops the camera stream.

## Browser requirements

Camera access requires a supported browser and a secure context (HTTPS, such as GitHub Pages). The user must grant camera permission. Fullscreen and spoken narration depend on browser and device support.

## Project files

- index.html — cinematic loading screen
- game.html — fullscreen live camera preview
- manifest.json — installable web app metadata
- sw.js — app-shell service worker
- readme.md — project information

The icon.png file is referenced by the HTML and manifest but is not included in this repository update.
