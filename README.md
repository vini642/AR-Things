# Virtual Atari — Phase 3.1

This build uses the custom Blockbench exports supplied for the Atari console and TV, plus the new joystick/controller model. Javatari runs the Atari 2600 game and its live screen is mapped onto the TV's front display surface.

## GitHub Pages

Upload the ZIP contents to the repository root. Keep `index.html` at the root and preserve this asset layout:

```text
index.html
assets/
  atari/
    model.obj
    materials.mtl
    texture.png
  tv/
    model.obj
    materials.mtl
    texture.png
  controller/
    model.obj
    materials.mtl
    texture.png
```

Enable GitHub Pages and open the HTTPS site in a WebXR-compatible Android browser.

## Local testing

From this folder run `python -m http.server 8000`, then open `http://localhost:8000`. Immersive AR generally requires HTTPS, so use the GitHub Pages HTTPS URL for phone AR.

## AR placement

1. Tap **Enter AR**.
2. Choose **Place TV**, **Place Atari**, or **Place Joystick**.
3. Aim at a flat floor or tabletop until the ring appears.
4. Tap to place the selected model.

The TV's live display is fitted inside the screen-off mockup face included in the supplied TV OBJ. At placement time, models remain upright and turn their front (+Z) toward the phone; the hit-test pose is used for position rather than copying its device-dependent yaw.

## ROMs and dependencies

The supplied homebrew ROM remains built in. Use **Load ROM file** for `.a26`, `.bin`, `.rom`, `.zip`, or `.gz` cartridges. Three.js and Javatari are loaded from public CDNs, so an internet connection is required.

Javatari is AGPL-3.0; retain its license and meet its source/distribution obligations when publishing modified/distributed copies.
