# 4D Game Engine — Milestone 5: True 3D Textures

A dependency-free JavaScript foundation for a browser-based 4D game engine. This corrected milestone uses **genuine 3D texture volumes** for the 3D cells that make up a 4D object's boundary. It replaces the earlier 2D-face UV mapping as the active material-texturing path.

## The dimensional model

A 4D solid's boundary is made of 3D cells. Therefore, each `Cell4D` owns a 3D texture coordinate (`u`, `v`, `w`) for each of its vertices. These coordinates are cell-local: the same geometric vertex can have different texture coordinates in different adjacent cells.

When a 3D hyperplane cuts through a 4D cell, `CrossSection4D` interpolates all three texture coordinates along each intersected edge. The resulting 2D polygon samples the original 3D texture volume. The cross-section does not flatten the volume into an ordinary 2D image.

## What's included

### Milestone 1 — 4D Mathematics
- `Vector4`, `Matrix4`, `Rotation4D`, and `Transform4D`.

### Milestone 2 — 4D Objects
- `Vertex4D`, `Edge4D`, `Face4D`, `Cell4D`, `Mesh4D`, and `Hypercube`.
- Tesseract topology: 16 vertices, 32 edges, 24 square faces, and 8 cubic cells.
- Automatic cell-local 3D texture coordinate generation using a basis for each cell's embedded 3D space.

### Milestone 3 — Projection System
- `Projection4D` converts `Mesh4D` into `Mesh3D` using perspective or orthographic projection.
- Per-face 3D texture coordinates and owning-cell material indices are retained in the projected mesh.
- Near-plane culling preserves valid topology; partial clipping is not implemented yet.

### Milestone 4 — Cross-section System
- `CrossSection4D` intersects a 4D mesh with an axis-aligned or arbitrary 3D hyperplane.
- Creates polygon faces, boundary edges, and a volume cell for closed sections.
- Interpolates the source cell's UVW texture coordinates at slice intersections.

### Milestone 5 — True 3D Textures
- `Texture3D`: RGBA8 voxel volumes with width, height, and depth.
- Trilinear and nearest-voxel sampling.
- Independent repeat, clamp, and mirror wrapping along U, V, and W.
- Procedural 3D checker, diagonal-band, and noise volume generators.
- Image-stack loading: multiple same-sized PNG/JPG/WebP images become Z/depth slices of one volume.
- Native WebGL2 `TEXTURE_3D` upload using `texImage3D`.
- `Material4D` references a `Texture3D` volume.
- `VolumeTextureRenderer` is a CPU reference/fallback renderer: it rasterizes surface triangles, perspective-correctly interpolates UVW coordinates, and samples the 3D volume per pixel.
- Demo displays a textured tesseract projection and a live 3D cross-section sampling the same volume.

> Renderer note: the demo currently uses a CPU reference rasterizer to make the volume mapping visible without a GPU mesh pipeline. `Texture3D.uploadWebGL2()` uploads the actual 3D voxel volume to WebGL2; a full accelerated WebGL2 renderer can replace the CPU path later. The old `Texture2D` and `CanvasTextureRenderer` files remain exported only as legacy 2D utilities; `Material4D` no longer accepts them as 4D surface textures.

## Run the demo (Windows)

Double-click `START-DEMO.bat`. It starts a local server and opens the browser demo. Keep the terminal open while using the demo; press `Ctrl+C` to stop the server.

## Run the demo (any platform)

From this project folder:

```bash
python -m http.server 8000
```

Then visit `http://localhost:8000/demo/`. Do not open `demo/index.html` directly using `file://`; browsers commonly block JavaScript ES module imports from local files.

## 3D texture/material API

Create a procedural volume and assign it to a material:

```js
import { Hypercube, Material4D, Texture3D } from "./src/index.js";

const grassVolume = Texture3D.createNoise(32, {
  seed: 42,
  filter: "linear",
  wrapU: "repeat",
  wrapV: "repeat",
  wrapW: "repeat"
});

const grass = new Material4D({
  name: "Grass Volume",
  texture3D: grassVolume,
  roughness: 1,
  metallic: 0
});

const tesseract = Hypercube.create(2, { materials: [grass] });
```

Or generate a volume from an arbitrary function. The callback receives integer voxel indices and normalized coordinates, and returns RGB/RGBA byte values:

```js
const bands = Texture3D.fromFunction(32, 32, 32,
  (x, y, z, u, v, w) => {
    const stripe = (Math.floor((u + v + w) * 8) & 1) === 0;
    return stripe ? [45, 130, 95, 255] : [20, 45, 40, 255];
  },
  { name: "3D Bands" }
);
```

Each cell maps its own vertices into the texture volume:

```js
const cell = tesseract.cells[0];
const uvw = cell.getTextureCoordinate(vertexIndex); // [u, v, w]
const rgba = grassVolume.sample(uvw[0], uvw[1], uvw[2]);
```

Slice the tesseract; every resulting face carries per-vertex UVW coordinates sampled from the original cell:

```js
import { CrossSection4D } from "./src/index.js";

const section = new CrossSection4D({ axis: "W", position: 0 }).slice(tesseract);
const faceUVW = section.faceTextureCoordinates3D[0];
```

Upload the volume to a WebGL2 context:

```js
const gl = canvas.getContext("webgl2");
const gpuTexture = grassVolume.uploadWebGL2(gl); // a TEXTURE_3D resource
```

## Run automated tests

Requires Node.js 18+:

```bash
npm test
```

Or run directly:

```bash
node --test
```

Angles are in radians throughout the engine. Texture coordinates are normalized volume coordinates in the 0..1 range unless a wrapping mode is used to repeat/mirror them.


## Experimental phone AR preview

Open `demo/ar.html` from an HTTPS-hosted copy of this project in a compatible Android browser. The AR preview uses WebXR immersive AR with hit testing and imports Three.js 0.170.0 from jsDelivr. It uses the existing `Hypercube`, `Rotation4D`, `Mesh4D`, and `CrossSection4D` code to create a 3D slice, then converts that slice into Three.js geometry for AR rendering.

The AR preview is an early integration experiment: it currently renders a simple blue material and wireframe edges, not the engine's 3D volume textures. Device/browser support for WebXR immersive AR and hit testing is required; localhost or HTTPS is required by WebXR. The original 2D demo remains unchanged apart from a link to the AR preview.
