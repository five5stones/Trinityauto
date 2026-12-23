# Trinity Auto 2 Test
Install builds/Trinity-Auto-2.0-test1.apk alongside 1.6. Test parked first. Grant location and notification access to the test app. Select Plexamp, play a downloaded song, then use Where to? to enable autoplay. It requests playback after 4 or 8 seconds. For automatic cold startup Trinity must open on boot, e.g. as the default Home app. Wake uses screen broadcasts and observed playback. Head unit power management and Plexamp session availability may affect both.

Where to? searches bundled island data. Pick a result with live GPS to begin. Tap the view control for heading-up, perspective or north-up. Tap the GPS chip to follow again. Use the expand button for full screen. Google Maps opens separately with the entered destination. No Google API credentials are used.

This is a prototype. Use reliable navigation for driving. The map uses a simplified road graph, nearest nodes, approximate speed weights and geometric turn estimates. Some restrictions, roundabouts, address matches and destination approaches will be inaccurate. Voice needs Android speech data. Guidance is intended for foreground use. Island mode uses a geographic bounding box. Mainland map tiles require connectivity.

## Development
The v1 Java reference is historical. Build from the repository root using bash v2/build.sh. The script expects Java 21, zip, Apktool 2.11.1 (/tmp/a.jar), ECJ 3.38.0 (/tmp/e.jar), Android API 34 (/tmp/android.jar), R8 8.3.37 (/tmp/r.jar), uber-apk-signer 1.3.0 (/tmp/sign.jar) and a private signing keystore and pass file outside Git. Only Drive classes are added to the second dex. PlaybackResume comes from the original smali.

The derived island database is © OpenStreetMap contributors under ODbL 1.0. See decoded/assets/NOTICE.txt. Regenerate with Python osmium and python v2/island.py path-to-extract.osm.pbf from https://download.geofabrik.de/europe/united-kingdom/england/isle-of-wight-latest.osm.pbf

For the simulated route test, run python -m http.server 8123 --bind 127.0.0.1 -d decoded/assets and node v2/test.cjs in separate terminals with Playwright and Chromium installed.
