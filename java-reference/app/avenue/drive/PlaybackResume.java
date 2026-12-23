package app.avenue.drive;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.media.browse.MediaBrowser;
import android.media.session.MediaController;
import android.media.session.PlaybackState;
import android.os.Handler;
import java.util.function.Consumer;

/* loaded from: classes.dex */
final class PlaybackResume {
    private int attempt;
    private MediaBrowser browser;
    private Consumer<Boolean> completion;
    private final Context context;
    private MediaController controller;
    private final Handler main;
    private MediaController.Callback playback;
    private final Runnable timeout = new Runnable() { // from class: app.avenue.drive.PlaybackResume$$ExternalSyntheticLambda0
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.m35lambda$new$0$appavenuedrivePlaybackResume();
        }
    };

    /* renamed from: lambda$new$0$app-avenue-drive-PlaybackResume, reason: not valid java name */
    /* synthetic */ void m35lambda$new$0$appavenuedrivePlaybackResume() {
        finish(false);
    }

    PlaybackResume(Context context, Handler handler) {
        this.context = context;
        this.main = handler;
    }

    boolean pending() {
        return this.completion != null;
    }

    void start(String str, Consumer<Boolean> consumer) {
        cancel();
        this.completion = consumer;
        for (ResolveInfo resolveInfo : this.context.getPackageManager().queryIntentServices(new Intent("android.media.browse.MediaBrowserService").setPackage(str), 0)) {
            if (resolveInfo.serviceInfo != null && resolveInfo.serviceInfo.exported) {
                final int i = this.attempt;
                MediaBrowser mediaBrowser = new MediaBrowser(this.context, new ComponentName(resolveInfo.serviceInfo.packageName, resolveInfo.serviceInfo.name), new MediaBrowser.ConnectionCallback() { // from class: app.avenue.drive.PlaybackResume.1
                    @Override // android.media.browse.MediaBrowser.ConnectionCallback
                    public void onConnected() {
                        if (i == PlaybackResume.this.attempt) {
                            PlaybackResume.this.play();
                        }
                    }

                    @Override // android.media.browse.MediaBrowser.ConnectionCallback
                    public void onConnectionFailed() {
                        if (i == PlaybackResume.this.attempt) {
                            PlaybackResume.this.finish(false);
                        }
                    }

                    @Override // android.media.browse.MediaBrowser.ConnectionCallback
                    public void onConnectionSuspended() {
                        if (i == PlaybackResume.this.attempt) {
                            PlaybackResume.this.finish(false);
                        }
                    }
                }, null);
                this.browser = mediaBrowser;
                try {
                    mediaBrowser.connect();
                    this.main.postDelayed(this.timeout, 6000L);
                    return;
                } catch (RuntimeException unused) {
                    finish(false);
                    return;
                }
            }
        }
        finish(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void play() {
        final int i = this.attempt;
        try {
            MediaController mediaController = new MediaController(this.context, this.browser.getSessionToken());
            this.controller = mediaController;
            PlaybackState playbackState = mediaController.getPlaybackState();
            if (PlayerConnection.isPlaying(playbackState)) {
                finish(true);
            } else if (playbackState != null && (playbackState.getActions() & 516) != 0) {
                MediaController.Callback callback = new MediaController.Callback() { // from class: app.avenue.drive.PlaybackResume.2
                    @Override // android.media.session.MediaController.Callback
                    public void onPlaybackStateChanged(PlaybackState playbackState2) {
                        if (i == PlaybackResume.this.attempt && PlayerConnection.isPlaying(playbackState2)) {
                            PlaybackResume.this.finish(true);
                        }
                    }

                    @Override // android.media.session.MediaController.Callback
                    public void onSessionDestroyed() {
                        if (i == PlaybackResume.this.attempt) {
                            PlaybackResume.this.finish(false);
                        }
                    }
                };
                this.playback = callback;
                this.controller.registerCallback(callback, this.main);
                this.controller.getTransportControls().play();
            } else {
                finish(false);
            }
        } catch (RuntimeException unused) {
            finish(false);
        }
    }

    void cancel() {
        this.attempt++;
        this.main.removeCallbacks(this.timeout);
        this.completion = null;
        MediaController.Callback callback = this.playback;
        if (callback != null) {
            this.controller.unregisterCallback(callback);
        }
        this.playback = null;
        MediaBrowser mediaBrowser = this.browser;
        if (mediaBrowser != null) {
            mediaBrowser.disconnect();
        }
        this.controller = null;
        this.browser = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finish(boolean z) {
        Consumer<Boolean> consumer = this.completion;
        cancel();
        if (consumer != null) {
            consumer.accept(Boolean.valueOf(z));
        }
    }
}
