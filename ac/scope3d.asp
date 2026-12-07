<%@LANGUAGE="JSCRIPT"%>
<%
// ============================================================================
// scope3d.asp - Scope 3D for ACP, version 1.2
// Author: Marco Lorenzi - www.glitteringlights.com, October 2026
// Reads the telescope through ACP's Telescope object and returns its state as
// JSON for scope3d.html. Every value is read inside try/catch, so a property the
// driver does not support is simply returned as null.
//   connected  true/false            mode   ASCOM AlignmentMode: 0 AltAz, 1 Polar (fork), 2 German
//   lat        site latitude (deg), only with ?site=1 (scope3d.html asks at start and every few
//              minutes): from site.asp - ACP / telescope first, then ac\site.txt
//   latSrc     where lat came from (acp, registry, telescope, cache, file); siteError if none
//   ra/dec     as reported by the driver (hours / degrees)
//   alt/az     degrees               lst    local sidereal time (hours)
//   pier       ASCOM SideOfPier: 0 East, 1 West, -1 unknown
//   tracking / slewing / parked      true/false
// Install in ACP "Doc Root\ac" next to scope3d.html (needs site.asp and site.txt in the same folder).
// v1.2 (11-Oct-26): latitude from site.asp instead of the driver's SiteLatitude.
// ============================================================================
Response.ContentType = "application/json";
function g(f) { try { var v = f(); return (v === undefined) ? null : v; } catch (e) { return null; } }
// ---- Site: SiteInfo() is loaded from ac\site.asp (single source; ac\site.txt = fallback) ----
// Gives Site.name, lat, lon, elev, tz, utcOffset, tzLabel, tzTable, offsetAt(ms), warn, src (see site.asp).
function SiteCode() {
    var root = "C:\\Users\\Public\\Documents\\ACP Web Data\\Doc Root";
    try { root = String(Util.Prefs.WebRoot).replace(/\\$/, ""); } catch (e) {}
    var t = new ActiveXObject("Scripting.FileSystemObject").OpenTextFile(root + "\\ac\\site.asp", 1).ReadAll();
    var a = t.indexOf("function SiteInfo()"), m = /\r?\n\/\/[ \t]*-{20,}/g, b;
    if (a < 0) throw new Error("SiteInfo() not found");
    m.lastIndex = a; b = m.exec(t);
    if (!b) throw new Error("end marker of SiteInfo() not found");
    return t.substring(a, b.index);
}
var Site = null, SiteErr = "";
if (String(Request.QueryString("site")) == "1") try { eval(SiteCode()); Site = SiteInfo(); } catch (e) { SiteErr = "site.asp: " + (e.message || String(e)); }
if (Site && (Site.lat == null || Site.lon == null)) SiteErr = "site location not available from ACP, telescope or ac\\site.txt";
var T = Telescope;
var o = {
    connected: g(function () { return T.Connected; }) === true,
    mode:     g(function () { return T.AlignmentMode; }),   // 0 AltAz, 1 Polar/Fork, 2 GEM
    ra:       g(function () { return T.RightAscension; }),
    dec:      g(function () { return T.Declination; }),
    alt:      g(function () { return T.Altitude; }),
    az:       g(function () { return T.Azimuth; }),
    lst:      g(function () { return T.SiderealTime; }),
    pier:     g(function () { return T.SideOfPier; }),       // 0 East, 1 West, -1 unknown
    tracking: g(function () { return T.Tracking; }),
    slewing:  g(function () { return T.Slewing; }),
    parked:   g(function () { return T.AtPark; })
};
var s = [];
if (Site && Site.lat != null) { o.lat = Site.lat; s.push('"latSrc":"' + Site.src.lat + '"'); }
if (SiteErr) s.push('"siteError":"' + SiteErr.replace(/[\\"]/g, "\\$&") + '"');
for (var k in o) {
    var v = o[k];
    s.push('"' + k + '":' + ((typeof v == "number" && isFinite(v)) || typeof v == "boolean" ? v : "null"));
}
Response.Write("{" + s.join(",") + "}");
%>
