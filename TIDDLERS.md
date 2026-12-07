# Scope 3D v1.5 — tiddler changes in detail

All changes are made in ACP's **authoring environment** (Toolbox > Authoring System, or
`author.html`): open the tiddler, click **edit**, change, **done**, then publish/save as you
normally do. Reload the browser afterwards (Ctrl+F5 on PC; reload on phone/tablet).

Only one tiddler has to change (**System Status**). The other two are optional.

| Tiddler | Change | Required |
|---|---|---|
| System Status | One column added at the end of the main table | Yes |
| Scope 3D | New tiddler with a full-size view | No |
| MainMenu | One menu line pointing to the Scope 3D tiddler | No (only with the tiddler above) |

---

## 1. System Status — added column

### Where

The standard System Status tiddler has a table `sm_sysMon` with five columns:
Observatory, Telescope, Imager, Activity, Plan (with Tracking Errors below it). Scope 3D is a
**sixth column after Plan / Tracking Errors**. The end of the Plan column looks like this:

```html
                    <td width="158" height="48" valign="center" class="trackGraph"><div align="center" id="sm_trkGraphXY"></div></td>
                </tr>
            </table>
        </td>
                                      <-- the Scope 3D block goes HERE
    </tr>
</table>
<!-- Console Input Form LightBoxes -->
```

Paste the block from `Tiddlers/System Status - Scope 3D column (paste block).txt` between
`        </td>` and `    </tr>`. Nothing else in the tiddler changes: ACP's HTML, its
script and its 5-second refresh are untouched.

Alternatively, if your System Status is the unmodified ACP 8.x one, replace the whole text with
`Tiddlers/System Status - complete with Scope 3D.txt` (the standard tiddler plus this column and
one comment line after `<!-- Main Display -->`). If you have customised System Status, use the
paste block instead.

### What the block contains

```html
<!-- >>>> SCOPE 3D: START OF ADDED COLUMN >>>> ... -->     (1) start marker + notes
<!-- ===== SCOPE 3D column ... option list ===== -->        (2) options reference
<td valign="top">                                           (3) the new column
    <table style="margin:0">
        <tr><th width="200">Scope 3D</th></tr>              (4) header, same style as ACP's
        <tr><td style="padding:0;min-width:200px;width:200px">                  (5)
            <iframe src="/ac/scope3d.html?v=1.5&info=0&mini=1"                   (6)
                    frameborder="0" scrolling="no" height="268"
                    style="border:0;display:block;width:100%;height:268px"></iframe>  (7)
        </td></tr>
    </table>
</td>
<!-- <<<< SCOPE 3D: END OF ADDED COLUMN <<<< -->           (8) end marker
```

1. **Start marker** — who added it, that it is the only change, how to remove it.
2. **Options reference** — every address option, so you can change the panel without this guide.
   Both comments are HTML comments: visible only while editing.
3. **Column** — `valign="top"` aligns it with ACP's columns.
4. **Header** — a normal `<th>`, so it takes ACP's theme colours. `width="200"` sets the column width.
5. **Cell** — `padding:0` so the frame touches the header edges; `min-width:200px;width:200px`
   stops phones and tablets from squeezing the column (the page scrolls instead).
6. **Address** — `/ac/scope3d.html` with:
   - `v=1.5` — version tag. Raise it after every update (e.g. `v=1.6`) so browsers load the new
     file instead of a cached copy.
   - `info=0` — hides the RA/Dec/Alt/Az details panel (warnings such as "Telescope not connected"
     still appear).
   - `mini=1` — **keep**: compact panel with the Top/N/S/E/W/Iso buttons; clicking the model
     opens the large window; the panel reads the telescope position from this page.
   - add any other option here, e.g. `&model=Twin&color=1e6fd9` (see README).
7. **Frame size** — `width:100%` follows the header width exactly; `height="268"` and
   `height:268px` give a fixed height that every browser (including older iPhone/iPad Safari)
   honours. To change the size, change `th width="200"` and both `200px` values together, and
   both `268` values together.
8. **End marker** — to remove Scope 3D, delete everything from the start marker to here.

### Compatibility

PC (Edge, Chrome, Firefox), iPhone, iPad and Android:

- the panel keeps 200 × 268 px and is not squeezed by narrow screens;
- a tap or click on the model opens the large window, sized to the screen and re-fitted when the
  device is rotated; × (larger on touch screens), Esc or a click outside closes it;
- in the large window one finger rotates, two fingers zoom; over the small panel the page
  scrolls normally;
- ACP's own touch confirmations and labels are unchanged.

### Web-server load

The panel uses the values ACP's System Status already fetches every 5 s from
`asystemstatus.asp` (RA, Dec, Alt, Az, LST, GEM side, scope status). It calls `scope3d.asp`
only every 30 s (parked, mount type, latitude), once per second while the mount slews, and not
at all while the page is hidden or the large window is open.

---

## 2. Scope 3D — optional stand-alone tiddler

A full-size view (mouse/touch orbit and zoom, details panel) for its own page.

1. In the authoring environment create a **new tiddler** named `Scope 3D`.
2. Paste the whole text of `Tiddlers/Scope 3D (stand-alone tiddler).txt`.
3. Save.

The text between `/%` and `%/` is a TiddlyWiki comment (shown only while editing) with the
option list. The last line is the frame:

```html
<html><iframe src="/ac/scope3d.html?v=1.5" style="width:100%;height:430px;border:0"></iframe></html>
```

Add options after `v=1.5` (e.g. `&model=SchmidtCassegrain&mount=fork`); change `430px` for a
taller or shorter view. Outside System Status the page uses adaptive polling: 1 s slewing,
5 s connected, 30 s parked or disconnected, nothing while hidden.

---

## 3. MainMenu — optional menu entry

Adds "Scope 3D" to the **Observatory Info** menu, opening the stand-alone tiddler.
In MainMenu find the System Status line of the Observatory Info block:

```html
<div class="subItem"><a href="javascript:;" title="Status and control center" onClick="story.displayTiddler(this,'System Status',null,config.options.chkAnimate,false)">System Status Display</a></div>
```

and add directly below it:

```html
<!-- Scope 3D v1.5 (www.glitteringlights.com): live 3D view of the telescope -->
<div class="subItem"><a href="javascript:;" title="Live 3D view of where the telescope is pointing" onClick="story.displayTiddler(this,'Scope 3D',null,config.options.chkAnimate,false)">Scope 3D</a></div>
```

The name in `displayTiddler(this,'Scope 3D',…)` must match the tiddler name exactly.
