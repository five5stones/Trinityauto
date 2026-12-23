package app.avenue.drive;

import android.content.ContentResolver;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.ParcelFileDescriptor;
import android.util.JsonReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONException;

/* loaded from: classes.dex */
final class ActiveRoute {
    private static final int MAX_POINTS = 300000;
    private static final Uri PROVIDER = Uri.parse("content://app.vela.trinitytest.active-route");
    static final String VELA_TEST = "app.vela.trinitytest";
    private int generation;
    private final Handler main;
    private boolean pending;
    private final Consumer<String> render;
    private final ContentResolver resolver;
    private String revision;
    private boolean watching;
    private final ExecutorService worker = Executors.newSingleThreadExecutor();

    ActiveRoute(ContentResolver contentResolver, Handler handler, Consumer<String> consumer) {
        this.resolver = contentResolver;
        this.main = handler;
        this.render = consumer;
    }

    void watch(boolean z) {
        if (this.watching == z) {
            return;
        }
        this.watching = z;
        this.generation++;
        this.revision = null;
        if (z) {
            poll();
        } else {
            this.render.accept("[]");
        }
    }

    void poll() {
        if (!this.watching || this.pending) {
            return;
        }
        this.pending = true;
        final int i = this.generation;
        final String str = this.revision;
        this.worker.execute(new Runnable() { // from class: app.avenue.drive.ActiveRoute$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m1lambda$poll$1$appavenuedriveActiveRoute(str, i);
            }
        });
    }

    /* renamed from: lambda$poll$1$app-avenue-drive-ActiveRoute, reason: not valid java name */
    /* synthetic */ void m1lambda$poll$1$appavenuedriveActiveRoute(String str, final int i) {
        final Snapshot snapshot = read(str);
        this.main.post(new Runnable() { // from class: app.avenue.drive.ActiveRoute$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m0lambda$poll$0$appavenuedriveActiveRoute(i, snapshot);
            }
        });
    }

    /* renamed from: lambda$poll$0$app-avenue-drive-ActiveRoute, reason: not valid java name */
    /* synthetic */ void m0lambda$poll$0$appavenuedriveActiveRoute(int i, Snapshot snapshot) {
        this.pending = false;
        if (this.watching && i == this.generation && snapshot != null) {
            this.revision = snapshot.revision;
            this.render.accept(snapshot.line);
        }
    }

    void close() {
        watch(false);
        this.worker.shutdownNow();
    }

    private Snapshot read(String str) {
        try {
            Bundle bundleCall = this.resolver.call(PROVIDER, "activeRouteV1", str, (Bundle) null);
            if (bundleCall != null) {
                String string = bundleCall.getString("revision");
                ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) bundleCall.getParcelable("line");
                if (parcelFileDescriptor != null) {
                    return new Snapshot(string, readLine(parcelFileDescriptor));
                }
                if (string != null) {
                    if (string.equals(str)) {
                        return null;
                    }
                    return new Snapshot(string, "[]");
                }
            }
        } catch (IOException | RuntimeException unused) {
        }
        if (str == null) {
            return null;
        }
        return new Snapshot(null, "[]");
    }

    private static String readLine(ParcelFileDescriptor parcelFileDescriptor) throws IOException {
        JSONArray jSONArray = new JSONArray();
        try {
            JsonReader jsonReader = new JsonReader(new InputStreamReader(new ParcelFileDescriptor.AutoCloseInputStream(parcelFileDescriptor), StandardCharsets.UTF_8));
            try {
                jsonReader.beginArray();
                while (jsonReader.hasNext()) {
                    if (jSONArray.length() == MAX_POINTS) {
                        throw new IOException("Route is too large");
                    }
                    jsonReader.beginArray();
                    double dNextDouble = jsonReader.nextDouble();
                    double dNextDouble2 = jsonReader.nextDouble();
                    jsonReader.endArray();
                    if (dNextDouble < -180.0d || dNextDouble > 180.0d || dNextDouble2 < -90.0d || dNextDouble2 > 90.0d) {
                        throw new IOException("Invalid route coordinate");
                    }
                    jSONArray.put(new JSONArray().put(dNextDouble).put(dNextDouble2));
                }
                jsonReader.endArray();
                jsonReader.close();
                return jSONArray.toString();
            } finally {
            }
        } catch (JSONException e) {
            throw new IOException(e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Snapshot {
        final String line;
        final String revision;

        Snapshot(String str, String str2) {
            this.revision = str;
            this.line = str2;
        }
    }
}
