# Scope 3D for ACP

A live 3D view of where the telescope is pointing, drawn on the real mount geometry (German equatorial, equatorial fork or alt-az), for the [ACP Observatory Control](https://acpx.dc3.com/) web UI.

Author: Marco Lorenzi, [www.glitteringlights.com](https://www.glitteringlights.com). `scope3d.html` is version 1.5 and `scope3d.asp` is version 1.2 (November 2026).

## About ACP

[ACP Observatory Control](https://acpx.dc3.com/) by DC-3 Dreams is Windows software that runs a robotic or remote observatory. It controls the telescope mount, camera, focuser, rotator, dome or roof and weather safety through ASCOM. It runs imaging plans, and with **ACP Scheduler** it decides by itself what to observe each night. ACP includes a built-in web server with a browser interface. Its pages, called *tiddlers*, can be added and edited by the user. This project is one such add-on: it is installed in ACP's web folder (`C:\Users\Public\Documents\ACP Web Data\Doc Root\ac\`) and appears as a page in the ACP web UI.

## What it does

- `scope3d.asp` reads the telescope through ACP's Telescope object and returns its state as JSON: Alt/Az, RA/Dec, LST, side of pier, mount type, tracking, slewing and parked.
- `scope3d.html` converts the pointing into the two axis angles of the mount and turns a 3D telescope model smoothly to that position.
- Polling adapts to keep the web server load low: every second while slewing, and slower when idle, parked or disconnected.
- Equatorial mounts are drawn from HA/Dec, so the side of pier and the meridian flip look right.
- The site latitude comes from `site.asp` (from ACP or the telescope, with `site.txt` as fallback).
- Inside ACP's System Status it can run as a small panel.
- Telescope models: Refractor, Reflector, Schmidt-Cassegrain, Ritchey-Chrétien (closed tube and truss), Twin and Default.

## Files

| File | Where it goes |
|---|---|
| `ac/scope3d.html` | `C:\Users\Public\Documents\ACP Web Data\Doc Root\ac\`: the 3D page |
| `ac/scope3d.asp` | same folder: telescope state as JSON |
| `ac/site.asp`, `ac/site.txt` | same folder: site latitude. `site.txt` is a **sample**, so edit it |
| `ac/three.min.js`, `ac/OBJLoader.js` | same folder: the three.js 3D library and its OBJ model loader |
| `ac/3DModels/*.obj` | `...\Doc Root\ac\3DModels\`: telescope models |

## Install

1. Copy everything in `ac/` to `C:\Users\Public\Documents\ACP Web Data\Doc Root\ac\`, keeping the `3DModels` subfolder. If you already have `site.asp`/`site.txt` from another of my tiddlers, keep yours.
2. In the ACP web UI (author mode), create a tiddler `Scope 3D` with this body:

   ```
   <html><iframe src="/ac/scope3d.html?v=1.5" style="width:100%;height:700px;border:0" title="Scope 3D"></iframe></html>
   ```

3. Choose your mount type and telescope model in the page settings (see `CONFIG` at the top of `scope3d.html`).

Raise `?v=` whenever you update the files, so the browser loads the new page.

Test: `/ac/scope3d.asp?site=1` should return the telescope state and the site latitude as JSON.

## Credits and licences

- Telescope 3D models (Refractor, Reflector, SchmidtCassegrain, RitcheyChretien, RitcheyChretienTruss, Default) are by Rob Morgan, from [GS.Point3D](https://github.com/rmorgan001/GS.Point3d), under GNU GPL v3.
- `Twin.obj` is by Marco Lorenzi, derived from Rob Morgan's `Refractor.obj` (GPL v3).
- [three.js](https://threejs.org) and `OBJLoader.js` are © three.js authors, MIT licence.
- Because the models are GPL v3, this project is released under the **GNU GPL v3**. See [LICENSE](LICENSE).
