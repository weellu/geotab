# geotab
Chrome extension to show Geocaching related links meaningful for Finnish geocachers


## Copyrights of logos used

- The <a href="http://www.geocaching.com">Geocaching</a> logo is a registered trademark of Groundspeak, Inc. DBA Geocaching. Used with permission.
- Wikipedia logo used is public domain. Original (https://en.wikipedia.org/wiki/Wikipedia_logo#/media/File:Black_W_for_promotion.png)
- Kiven Alla, Geocache.fi, Mysteerikurssi and 6123tampere logos are used under permission of copyright holders.
- Search icon is licensed under public domain
- Wherigo, Waymarking and trackable icons used with kind permission of Geocaching HQ. Commercial use forbidden.
- Project-gc logo is used with kind permission of the copyright holders.
- Cachetur logo is used with kind permission of the copyright holders.
- Geocachingtoolbox logo used with kind permission of the copyright holders.

## Build (Chrome & Firefox)

Run `./build.sh`. It creates `dist/geotab-chrome.zip`, `dist/geotab-firefox.zip` and `dist/geotab-opera.zip`.
Chrome uses `manifest.json`, Firefox uses `manifest.firefox.json` and Opera uses `manifest.opera.json` (each copied as `manifest.json` into its package).

Opera does not allow extensions to replace the new tab page (Speed Dial), so the Opera version opens Geotab from a toolbar button instead (`opera-background.js`).

Test in Opera: open `opera://extensions` → enable Developer mode → "Load unpacked" → select `dist/opera`.

Test in Firefox: open `about:debugging#/runtime/this-firefox` → "Load Temporary Add-on…" → select `dist/firefox/manifest.json`.
