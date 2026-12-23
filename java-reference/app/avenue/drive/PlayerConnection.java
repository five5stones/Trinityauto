package app.avenue.drive;

import android.app.Activity;
import android.content.ComponentName;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import java.util.Collections;
import java.util.List;

/* loaded from: classes.dex */
final class PlayerConnection {
    static final String PLEXAMP = "tv.plex.labs.plexamp";
    static final String YOUTUBE_MUSIC = "com.google.android.apps.youtube.music";
    private MediaController controller;
    private final ComponentName listener;
    private boolean observing;
    private final Runnable onChange;
    private boolean preferRadio;
    private String preferred;
    private String radio;
    private final MediaSessionManager sessions;
    private final MediaSessionManager.OnActiveSessionsChangedListener sessionsChanged = new MediaSessionManager.OnActiveSessionsChangedListener() { // from class: app.avenue.drive.PlayerConnection$$ExternalSyntheticLambda0
        @Override // android.media.session.MediaSessionManager.OnActiveSessionsChangedListener
        public final void onActiveSessionsChanged(List list) {
            this.f$0.update(list);
        }
    };
    private final MediaController.Callback playbackChanged = new MediaController.Callback() { // from class: app.avenue.drive.PlayerConnection.1
        @Override // android.media.session.MediaController.Callback
        public void onPlaybackStateChanged(PlaybackState playbackState) {
            PlayerConnection.this.onChange.run();
        }

        @Override // android.media.session.MediaController.Callback
        public void onMetadataChanged(MediaMetadata mediaMetadata) {
            PlayerConnection.this.onChange.run();
        }

        @Override // android.media.session.MediaController.Callback
        public void onSessionDestroyed() {
            PlayerConnection.this.refresh();
        }
    };

    PlayerConnection(Activity activity, Runnable runnable) {
        this.sessions = (MediaSessionManager) activity.getSystemService(MediaSessionManager.class);
        this.listener = new ComponentName(activity, (Class<?>) MediaAccess.class);
        this.onChange = runnable;
    }

    void start(String str, String str2, boolean z) {
        this.preferred = str;
        this.radio = str2;
        this.preferRadio = z;
        refresh();
    }

    void refresh() {
        try {
            List<MediaController> activeSessions = this.sessions.getActiveSessions(this.listener);
            if (!this.observing) {
                this.sessions.addOnActiveSessionsChangedListener(this.sessionsChanged, this.listener);
                this.observing = true;
            }
            update(activeSessions);
        } catch (SecurityException unused) {
            stop();
            this.onChange.run();
        }
    }

    void stop() {
        if (this.observing) {
            this.sessions.removeOnActiveSessionsChangedListener(this.sessionsChanged);
        }
        this.observing = false;
        MediaController mediaController = this.controller;
        if (mediaController != null) {
            mediaController.unregisterCallback(this.playbackChanged);
        }
        this.controller = null;
    }

    boolean hasAccess() {
        return this.observing;
    }

    MediaController current() {
        return this.controller;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void update(List<MediaController> list) {
        String str;
        if (list == null) {
            list = Collections.emptyList();
        }
        MediaController mediaController = null;
        int i = 0;
        for (MediaController mediaController2 : list) {
            String packageName = mediaController2.getPackageName();
            boolean zEquals = packageName.equals(this.radio);
            if (zEquals || (str = this.preferred) == null || str.equals(packageName)) {
                boolean zIsPlaying = isPlaying(mediaController2.getPlaybackState());
                boolean z = this.preferRadio;
                if (!z || zEquals || zIsPlaying) {
                    int i2 = (zIsPlaying ? 8 : 0) + ((zEquals && z) ? 4 : 0) + ((packageName.equals(this.preferred) || YOUTUBE_MUSIC.equals(packageName) || PLEXAMP.equals(packageName)) ? 2 : 1);
                    if (i2 > i) {
                        mediaController = mediaController2;
                        i = i2;
                    }
                }
            }
        }
        if (this.controller == null || mediaController == null || !mediaController.getSessionToken().equals(this.controller.getSessionToken())) {
            MediaController mediaController3 = this.controller;
            if (mediaController3 != null) {
                mediaController3.unregisterCallback(this.playbackChanged);
            }
            this.controller = mediaController;
            if (mediaController != null) {
                mediaController.registerCallback(this.playbackChanged);
            }
            this.onChange.run();
        }
    }

    static boolean isPlaying(PlaybackState playbackState) {
        return playbackState != null && (playbackState.getState() == 3 || playbackState.getState() == 6 || playbackState.getState() == 8 || playbackState.getState() == 4 || playbackState.getState() == 5);
    }
}
