# [Trinity Auto 2.0 test build and instructions](v2/README.md)

Use the v2 build script on this branch. The following notes describe the original recovery.

# Trinity Auto 1.6-test (7)
Recovered from the Route Test APK. Package app.avenue.drive, minimum Android API 24, target 34.

## Edit and build
Use decoded/ as the working Apktool project. Edit the map in assets/map.js and assets/map.html under that directory. The launcher and media logic live in smali/app/avenue/drive/ including DashboardActivity.smali and MediaAccess.smali. Resources and AndroidManifest.xml are decoded XML.

With Java 21 and Apktool 2.11.1 installed, run from this directory

    apktool b decoded -o Trinity-unsigned.apk

Use Android SDK Build Tools zipalign before signing with apksigner. An in-place update requires the original signing key. Keep keys outside this project. Test on a spare device or emulator before setting the default launcher.

## Reading the code
java-reference/ contains JADX 1.5.2 output for navigation only. Edits there do not affect the APK. Two methods in DashboardActivity (choose and its sorting lambda) have stubs. See DashboardActivity-alternate.java.txt for a second reconstruction with uncertain switch logic. Check the corresponding smali for exact behavior. Original Gradle files, comments and private signing keys are unavailable.

Verified unsigned rebuild and archive integrity. Device behavior has not been tested.

## Original files
The originals directory holds the uploaded APK and the recovered project snapshot. Run `cd originals && sha256sum -c SHA256SUMS` to verify both.
