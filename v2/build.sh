#!/bin/bash
set -eu
export JAVA_TOOL_OPTIONS="-Duser.home=/tmp"
work=$(mktemp -d)
java -jar /tmp/e.jar -proc:none -1.8 -cp /tmp/android.jar -d "$work" v2/Drive.java
java -cp /tmp/r.jar com.android.tools.r8.D8 --min-api 24 --lib /tmp/android.jar --output "$work" "$work"/app/avenue/drive/Drive*.class
mv "$work/classes.dex" "$work/classes2.dex"
java -jar /tmp/a.jar b decoded -o "$work/Trinity.apk"
(cd "$work"; zip -q Trinity.apk classes2.dex)
java -jar /tmp/sign.jar -a "$work/Trinity.apk" --ks /workspace/private/trinity.jks --ksAlias test --ksPass "$(cat /workspace/private/pass)" --ksKeyPass "$(cat /workspace/private/pass)" -o "$work"
cp "$work/Trinity-aligned-signed.apk" /workspace/Trinity-Auto-2.0-test1.apk
