# Virtual Atari — Phase 3 (AR placement)

This build uses the custom Blockbench OBJ models supplied for the Atari console and CRT television. The TV display is a curved 4:3 plane over the exported TV screen face, driven by the live Javatari screen texture.

## Run locally

Use a local HTTP server (do not open `index.html` as a `file://` URL):

```powershell
py -m http.server 8000
```

Open `http://localhost:8000`.

## Publish with GitHub Pages

Keep `index.html` at the repository root and upload the whole `assets/` folder alongside it:

- `assets/atari/model.obj`, `materials.mtl`, `texture.png`
- `assets/tv/model.obj`, `materials.mtl`, `texture.png`

## AR controls

1. Open the GitHub Pages HTTPS URL on a compatible Android browser/device with WebXR immersive AR support.
2. Tap **Enter AR** and grant camera permission.
3. Aim at a tabletop or floor until the placement ring appears.
4. Select **Place TV**, then tap the screen to place it.
5. Select **Place Atari**, then tap a surface to place the console separately.
6. Tap **Exit AR** to return to the 3D preview.

The virtual joystick remains a small procedural accessory because no joystick model was included in the uploads. The Atari and TV themselves use the uploaded models.

## Technologies and licenses

- Three.js 0.170.0, including MTLLoader and OBJLoader (MIT).
- Javatari 5.0.4 embedded build (AGPL-3.0); preserve upstream notices and comply with the license when distributing.
- WebXR hit-test API requires a secure context and compatible browser/device.
