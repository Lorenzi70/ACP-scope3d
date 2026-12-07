# Scope 3D for ACP — a live 3D view of your telescope in the System Status page

Hi all,

I'd like to share a small add-on I've been building for the ACP web interface:
**Scope 3D**, a live 3D model of the telescope that shows where the mount is pointing.
It's built into the **System Status** page, next to the standard columns.

[Image: scope3d_models_gallery.png — the available models, mounts and colour states]

## Why

When I check the observatory remotely, especially from a phone, the numbers in System
Status tell me where the scope is, but not what it looks like: which side of the pier the
tube is on, whether it has flipped, or whether it's heading toward the roof or the pier.
GS.Point3D by Rob Morgan solves this beautifully on the desktop. I wanted the same thing
inside ACP's own web page, available from any browser and for every mount type.

## What it does

- **Draws the real mount geometry:** German equatorial, equatorial fork or alt-az. The
  polar axis is tilted to your latitude, and the pointing direction is converted into the
  mount's real axis angles, so the tube points where ACP says it does.
- **GEM side of pier and meridian flip:** the tube and counterweight follow the driver's
  `SideOfPier`, so you see the flip happen. It works in both hemispheres; I run it on a
  southern-hemisphere site.
- **Detects the mount type and latitude automatically** from the driver. Both can be
  overridden.
- **Telescope models:** Refractor, Reflector, Schmidt-Cassegrain, Ritchey-Chrétien,
  RC truss and a default model from GS.Point3D, plus a Twin tandem pair I made from the
  refractor, or a simple built-in tube.
- **State colours, the same for every model:** red = connected, yellow = slewing,
  blue = parked, grey = disconnected or no data. All of them are configurable.
- **System Status panel:** a compact view with Top / N / S / E / W / Iso buttons. Click
  the model to open a large window with mouse orbit and zoom; close it with ×, Esc or a
  click outside.
- **Phone friendly:** the view widens in narrow panels so the whole mount stays visible,
  and the large window turns portrait on an upright phone.
- **Light on the observatory PC:** inside System Status the panel reuses the telescope data
  ACP's own status page already fetches, and asks its own page only every 30 s (or every
  second during slews). Nothing is polled while the browser tab or phone screen is off.
- **Runs fully locally, with no internet access needed, and has a demo mode to try it
  without a telescope.

[Image: system_status_column.png — the panel in System Status and the large window]

## How it works

A small ASP page (`scope3d.asp`) in ACP's `Doc Root\ac` folder reads ACP's Telescope
object and returns JSON: Alt/Az, RA/Dec, LST, side of pier, alignment mode and
tracking/slewing/parked; the site latitude comes from `site.asp` (ACP, telescope, or a
`site.txt` fallback). The 3D page (`scope3d.html`, using three.js) moves the model smoothly
to each new position. It asks for data only as often as needed: once a second while
slewing, every 5 s when connected, every 30 s when parked or disconnected, and inside
System Status it reads the values ACP's own status page already shows. Nothing is installed on the
telescope side, and no ACP scripts are changed.

I checked the pointing in a browser against more than two thousand random sky positions at
northern, equatorial and southern latitudes, on all mount types and models. The tube
direction matches the reported Alt/Az exactly, and on a GEM the counterweight is never
drawn up in the normal pointing state.

## Installation (short version)

1. Copy the contents of `Doc Root/ac` from the zip (including `3DModels`) to
   `C:\Users\Public\Documents\ACP Web Data\Doc Root\ac\` and put your site into
   `site.txt` (it ships with example values).
2. With the scope connected, open `http://<your-acp>/ac/scope3d.asp?site=1`. You should
   see one line of JSON.
3. In the authoring environment, edit **System Status** and paste the Scope 3D column
   from `Tiddlers/System Status - Scope 3D column (paste block).txt`. Save, then Ctrl+F5.

Choose the model and colours in the frame address, for example
`/ac/scope3d.html?v=1.5&model=SchmidtCassegrain&color=1e6fd9&mini=1`, or set your defaults
once in the **CONFIG** block at the top of `scope3d.html`. The README in the zip lists
every option and a troubleshooting table, and TIDDLERS.md explains each tiddler change.

## Credits

- The telescope 3D models are by **Rob Morgan**, from **GS.Point3D**
  (https://github.com/rmorgan001/GS.Point3d), used under the GNU GPL v3. Many thanks
  to Rob for GS.Point3D and Green Swamp Server. The pier-side convention also matches
  his.
- 3D rendering by **three.js** (https://threejs.org, MIT licence).
- ACP Observatory Control by DC-3 Dreams.

## Download

[attach Scope3D_v1.5.zip]

Feedback, bug reports and screenshots of your own setups are very welcome, especially
from fork and alt-az users and from other drivers than Green Swamp Server.

Clear skies,
Marco Lorenzi — www.glitteringlights.com
