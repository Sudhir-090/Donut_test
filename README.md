# Donut Studio 🍩

An interactive 3D donut you can orbit, zoom, spin, bounce, and re-flavour — built with Sculta and Three.js.

## Features

- **Drag** to orbit, **scroll / pinch** to zoom
- **Click / tap the donut** to spin it and make it bounce
- **Five icing flavours:** Strawberry, Chocolate, Matcha, Blueberry, Vanilla
- **Auto-spin** toggle and **Reset view**
- Responsive layout for desktop and mobile
- Fully static and self-contained: Three.js is vendored locally, so it also works offline

## Preview locally

Browsers block ES modules from `file://`, so serve the folder over HTTP:

```sh
cd "Donut test"
python -m http.server 8000
```

Then open <http://127.0.0.1:8000>.

On Windows you can also run `.\serve.ps1` from inside this folder.

## Files

| File | Purpose |
| --- | --- |
| `index.html` | The website (HTML, CSS, and Three.js module code) |
| `donut.glb` | Binary glTF model exported from Sculta (54 watertight parts) |
| `vendor/` | Local copy of Three.js r170 and the addons it needs |
| `donut.sculta` | Editable Sculta-Pipe source for the model |
| `preview.png` | 4-view Sculta studio render of the donut |
| `serve.ps1` | Windows helper for local preview |
| `.nojekyll` | Tells GitHub Pages to skip Jekyll processing |

## Rebuilding the model (optional)

From the parent workspace root (where the Sculta `sculta` binary lives):

```powershell
.\sculta\target\release\sculta.exe eval --strict --scene `
  --out "Donut test/donut.glb" `
  --render "Donut test/preview.png" `
  "Donut test/donut.sculta"
```

The model verifies with `WT=ok NM=0` for all 54 parts.
