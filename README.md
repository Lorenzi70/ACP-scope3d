# Scope 3D for ACP Observatory Control — v1.5

A live 3D view of where your telescope is pointing, built into the ACP web interface.
It draws the real geometry of the mount — German equatorial (GEM), equatorial fork or
alt-az — and turns the model to the telescope's actual position.

**Author:** Marco Lorenzi — www.glitteringlights.com — December 2026

<p align="center">
  <img src="Images/system_status_live.png" width="800" alt="Scope 3D as a column of ACP System Status during a Scheduler run"><br>
  <sub>Scope 3D as the last column of ACP's System Status page, during a Scheduler run (twin refractors on a GEM).</sub>
</p>
<p align="center">
  <img src="Images/large_window.jpg" width="800" alt="The large Scope 3D window, opened by clicking the model"><br>
  <sub>Click or tap the model to open the large window, which you can orbit and zoom. Close it with ×, Esc or a click outside.</sub>
</p>

## About ACP

[ACP Observatory Control](https://acpx.dc3.com/) by DC-3 Dreams is Windows software for running a robotic or remote observatory. Through ASCOM it controls the telescope mount, camera, focuser, rotator, dome or roof, and weather safety. It runs imaging plans, and with **ACP Scheduler** it decides by itself what to observe each night. ACP has a built-in web server with a browser interface. The pages of that interface are called *tiddlers*, and you can add and edit them.

Scope 3D is one such add-on. You install it in ACP's web folder (`C:\Users\Public\Documents\ACP Web Data\Doc Root\ac\`). It then appears as a column in ACP's System Status page, and optionally as a page of its own.

---

## Contents of this package

| Folder / file | Purpose |
|---|---|
| `README.md` | This file: features, configuration, troubleshooting, credits |
| `INSTALL.txt` | Short step-by-step installation |
| `TIDDLERS.md` | Detailed description of every tiddler change (System Status, stand-alone, MainMenu) |
| `Doc Root/ac/scope3d.html` | The 3D view. **CONFIG block at the top** for your defaults |
| `Doc Root/ac/scope3d.asp` | Reads the telescope through ACP and returns JSON |
| `Doc Root/ac/site.asp` | Site location (latitude etc.) from ACP / telescope, fallback `site.txt` |
| `Doc Root/ac/site.txt` | **Example** fallback site values — edit for your observatory |
| `Doc Root/ac/three.min.js`, `OBJLoader.js` | 3D library (three.js r128, MIT) |
| `Doc Root/ac/3DModels/Refractor.obj`, `Reflector.obj`, `SchmidtCassegrain.obj`, `RitcheyChretien.obj`, `RitcheyChretienTruss.obj`, `Default.obj` | Telescope models by Rob Morgan (GS.Point3D) |
| `Doc Root/ac/3DModels/Twin.obj` | Twin tandem model (derived from Refractor.obj) |
| `Doc Root/ac/3DModels/LICENSE-GS.Point3D.txt` | GPL v3 licence of the models |
| `Tiddlers/System Status - Scope 3D column (paste block).txt` | Column to paste into System Status |
| `Tiddlers/System Status - complete with Scope 3D.txt` | Complete System Status (ACP 8.x standard + Scope 3D column) |
| `Tiddlers/Scope 3D (stand-alone tiddler).txt` | Optional full-size tiddler |
| `Tiddlers/MainMenu - optional Scope 3D entry.txt` | Optional menu entry for the stand-alone tiddler |
| `Images/` | Screenshots |
| `Forum article - Scope 3D for ACP.md` | Announcement text for forums |

## Features

![Models, mounts and colour states](Images/scope3d_models_gallery.png)

- **Correct mount geometry.** The polar axis is tilted to your site latitude. Equatorial
  mounts are turned from Hour Angle / Dec (so the RA axis and counterweight bar are right
  even when pointing at the pole); alt-az mounts from Alt / Az.
- **GEM side of pier and meridian flip.** The tube and counterweight follow the driver's
  ASCOM `SideOfPier`, so you see the flip happen. Works in both hemispheres.
- **Automatic mount type** (`AlignmentMode`) and **latitude** (site.asp: ACP, telescope,
  then site.txt). Both can be forced.
- **Telescope models:** Refractor, Reflector, Schmidt-Cassegrain, Ritchey-Chrétien,
  RC truss and Default by Rob Morgan (GS.Point3D), a **Twin** tandem pair (two pointing
  lines), or a simple built-in tube.
- **State colours, the same for every model:** red = connected, yellow = slewing,
  blue = parked, grey = disconnected / no data. All configurable.
- **System Status integration.** A compact panel with view buttons (Top N S E W Iso) next
  to the standard ACP columns. Click/tap the model to open a large temporary window with
  orbit and zoom; close it with ×, Esc or a click outside.
- **Phone and tablet friendly** (iPhone, iPad, Android): fixed-size panel that is not
  squeezed, large window sized to the screen and re-fitted on rotation, one finger =
  rotate, two fingers = pinch zoom, bigger × on touch screens.
- **Minimal web-server load (v1.4/v1.5):**
  - In System Status the panel reads the telescope position from ACP's own status page
    (asystemstatus.asp, already refreshed every 5 s) and asks `scope3d.asp` only every
    30 s (parked, mount type, latitude) and once per second during slews.
  - Elsewhere: 1 s while slewing, 5 s connected, 30 s parked or disconnected.
  - No requests while the page is hidden (background tab, phone screen off); the small
    panel pauses while its large window is open.
- **Fully local.** No internet access needed. **Demo mode** (`demo=1`) without a telescope.

## Requirements

- ACP Observatory Control with its standard web interface (TiddlyWiki pages, `Doc Root\ac`).
  Developed and tested with ACP 8.x.
- A telescope driver connected in ACP (tested with Green Swamp Server).
- Any current desktop or mobile browser with WebGL.

## Installation

See `INSTALL.txt` (short) and `TIDDLERS.md` (every tiddler change explained).

## Configuration

### Defaults for every page — CONFIG block

Open `Doc Root\ac\scope3d.html` in a text editor. The `CONFIG` block is right after the
credits. Colours are 6-digit hex codes without `#`.

| Setting | Default | Meaning |
|---|---|---|
| `model` | `'Refractor'` | Model file in `3DModels` (no `.obj`): Refractor, Reflector, SchmidtCassegrain, RitcheyChretien, RitcheyChretienTruss, Default, Twin. `''` = built-in tube |
| `mount` | `''` | `''` = automatic (driver), or `'gem'`, `'fork'`, `'altaz'` |
| `lat` | `null` | `null` = automatic (site.asp), or degrees (south negative) |
| `pier` | `''` | `'invert'` if the driver reports side of pier reversed, `'auto'` = counterweight down |
| `colors.connected / slewing / parked / disconnected` | `c8322a / ffd200 / 3a7bd5 / 8a8a8a` | Tube colour per state |
| `rayColor`, `rayLength` | `ff4040`, `2.2` | Pointing line colour and length |
| `mountColors`, `background` | greys, `1e2126` | Mount parts and scene background |
| `showInfo` | `true` | RA/Dec/Alt/Az details panel (warnings always shown) |
| `poll` | `1000` | ms between requests while slewing |
| `pollIdle` | `5000` | ms while connected (tracking or stopped) |
| `pollParked`, `pollOff` | `30000` | ms while parked / disconnected or no data |
| `hostAux` | `30000` | System Status panel: ms between `scope3d.asp` checks for parked / mount / latitude |
| `siteRefresh` | `300` | Re-read the site latitude every N requests |
| `startView` | `'Iso'` | Top, North, South, East, West or Iso |
| `popupWidth`, `popupRatio`, `popupRatioPortrait` | `900`, `'3/2'`, `'4/5'` | Large window size and shape |

### Per page — address options

Options in the frame address (`/ac/scope3d.html?...`) override CONFIG:

| Option | Values | Meaning |
|---|---|---|
| `v=` | version, e.g. `1.5` | Keep and raise with each update so browsers load the new file |
| `model=` | model name | Telescope model |
| `color=`, `slewcolor=`, `parkcolor=`, `offcolor=` | hex | State colours |
| `raycolor=` | hex | Pointing line colour |
| `mount=` | `gem`, `fork`, `altaz` | Force the mount type |
| `lat=` | degrees | Force the site latitude |
| `pier=` | `invert`, `auto` | Only if a GEM is drawn on the wrong side of the pier |
| `info=0` | | Hide the details panel (warnings stay visible) |
| `poll=` | ms | Update interval while slewing |
| `mini=1` | | Compact System Status panel; click opens the large window |
| `demo=1` | | Simulated motion, no telescope needed |

### Site file — site.txt

`site.asp` takes the site from ACP and the telescope first; `site.txt` is only the
fallback (telescope disconnected, ACP without a site). The file in this package contains
**example values** — replace name, latitude, longitude, elevation and time zone with yours.
`site-cache.txt` is created automatically with the last good telescope values.

## Troubleshooting

| Symptom | Fix |
|---|---|
| "No data: …" | Open `/ac/scope3d.asp` directly: it must show one line of JSON. Check the files are in `Doc Root\ac` |
| "Site latitude not available" | Check `/ac/scope3d.asp?site=1` shows `"lat"`; fill in `site.txt` or set `lat` in CONFIG |
| "Telescope not connected" (grey model) | Connect the telescope in ACP |
| Wrong mount type | Set `mount=gem` (or `fork` / `altaz`) |
| GEM on the wrong side of the pier | Check `"pier"` in `/ac/scope3d.asp`; use `pier=invert` only if your driver reports it reversed |
| "Model … not found" | The `.obj` file must be in `Doc Root\ac\3DModels` and match the `model=` name |
| Old version still shown | Raise `v=` in the tiddler address and reload (Ctrl+F5 on PC) |
| Panel too narrow or squashed | Use the column block from `Tiddlers/` (fixed 200 × 268 px) |

## How it works

`scope3d.asp` reads ACP's `Telescope` object (RA/Dec, Alt/Az, sidereal time, side of pier,
alignment mode, tracking/slewing/parked) and, on request (`?site=1`), the site latitude from
`site.asp`. `scope3d.html` converts the position into the two axis angles of the mount,
chooses the GEM solution from the side of pier, and eases the three.js model to it. Inside
System Status it reuses the values ACP's own page already shows.

## Credits and licences

- **Scope 3D** (scope3d.html, scope3d.asp, site.asp, Twin.obj): Marco Lorenzi —
  www.glitteringlights.com
- **Telescope models** Refractor, Reflector, SchmidtCassegrain, RitcheyChretien,
  RitcheyChretienTruss and Default: **Rob Morgan**, **GS.Point3D** —
  https://github.com/rmorgan001/GS.Point3d — GNU GPL v3 (`3DModels/LICENSE-GS.Point3D.txt`).
  Twin.obj is derived from the Refractor model and is under the same licence.
- **three.js** and **OBJLoader.js** — https://threejs.org — MIT licence.
- ACP Observatory Control and the standard System Status tiddler are products of DC-3 Dreams.

## Version history

- **1.5** — System Status panel reads the telescope from ACP's own status page; scope3d.asp
  only every 30 s and during slews.
- **1.4** — Adaptive polling (1 s slewing, 5 s connected, 30 s parked/disconnected), no
  polling while hidden, small panel pauses while the large window is open.
- **1.3** — Equatorial mounts drawn from HA/Dec (correct RA axis and counterweight at the pole).
- **1.2** — Latitude from site.asp (ACP / telescope / site.txt) instead of the driver.
  iPhone/iPad: touch orbit and pinch zoom, large window sized in pixels and re-fitted on
  rotation, fixed-size System Status panel.
- **1.1** — CONFIG block; custom state colours; Twin model (round eyepieces, rings per tube);
  southern-hemisphere side-of-pier fix; phone layout.
- **1.0** — First release: GEM/fork/alt-az, GS.Point3D models, System Status panel.

## Licence

This project includes GPL v3 telescope models, so it is released under the **GNU GPL v3**. See [LICENSE](LICENSE).
