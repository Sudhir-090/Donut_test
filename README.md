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

## Publish on GitHub Pages

All asset paths are relative (`./donut.glb`, `./vendor/...`), so the site works from a project URL such as `https://<username>.github.io/<repo>/`.

### Option A — Publish this folder as its own repository

1. Create a new repository on GitHub.
2. Push the **contents** of this `Donut test` folder to the repository's default branch (`main`):

   ```sh
   cd "Donut test"
   git init
   git add .
   git commit -m "Publish Donut Studio"
   git branch -M main
   git remote add origin https://github.com/<username>/<repo>.git
   git push -u origin main
   ```

3. In the repository, go to **Settings → Pages**.
4. Set **Source** to **Deploy from a branch**, choose **Branch: `main`** and **Folder: `/ (root)`**, then click **Save**.
5. Wait a minute for the deployment, then open `https://<username>.github.io/<repo>/`.

The included `.nojekyll` file tells GitHub Pages to serve the files as-is.

### Option B — Publish from a parent repository (GitHub Actions)

If you push the parent workspace that contains this `Donut test` folder, the workflow at `.github/workflows/pages.yml` builds and deploys this folder automatically.

1. Push the parent repository to GitHub (default branch `main` or `master`).
2. Go to **Settings → Pages** and set **Source** to **GitHub Actions**.
3. Push to the default branch, or run **Actions → Deploy Donut Studio to GitHub Pages → Run workflow**.
4. Open the URL shown by the deployment.

No build step is required — the workflow uploads the `Donut test` folder as the static site artifact.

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
